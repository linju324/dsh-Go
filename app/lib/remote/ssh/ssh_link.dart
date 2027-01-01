import 'dart:async';

import 'package:dsh_client/dsh_client.dart';

import '../../app_platform.dart';
import '../../l10n/l10n.dart';
import '../link_status.dart';
import 'isolated_ssh_transport.dart';
import 'local_forward.dart';
import 'remote_bootstrap.dart';
import 'ssh_host_config.dart';
import 'ssh_transport.dart';

/// What the person is asked on first contact with a host.
class HostKeyPrompt {
  const HostKeyPrompt({required this.hostName, required this.address, required this.key});

  final String hostName;
  final String address;
  final PresentedHostKey key;
}

/// Shows the "trust this host?" question; true to pin and continue.
typedef HostKeyPrompter = Future<bool> Function(HostKeyPrompt prompt);

/// Persists a newly trusted key for the host.
typedef HostKeyPinner = Future<void> Function(PresentedHostKey key);

/// Logs in to the `dsh web` behind the tunnel.
typedef DshClientConnector = Future<DshClient> Function({
  required Uri baseUri,
  required String token,
  required String hostHeader,
});

Future<DshClient> _defaultConnector(Uri baseUri, RemoteDshEndpoint endpoint) => DshClient.connect(
  baseUri: baseUri,
  cookie: endpoint.loginCookie,
  token: endpoint.loginCookie == null ? endpoint.token : null,
  hostHeader: endpoint.authority,
  // The worker reads through the same local forward, including the remote
  // Host header and cookie. Leave all other RPCs on the shared connection.
  backgroundSessionLists: appOperatingSystem != 'ohos',
);

/// Trust-on-first-use check against the pinned fingerprint.
enum HostKeyVerdict { trusted, unknown, mismatch }

HostKeyVerdict checkHostKey(SshHostConfig config, PresentedHostKey key) {
  final pinned = config.hostKeyFingerprint;
  if (pinned == null || pinned.isEmpty) return HostKeyVerdict.unknown;
  return pinned == key.fingerprint ? HostKeyVerdict.trusted : HostKeyVerdict.mismatch;
}

HostLinkError hostKeyMismatchError(SshHostConfig config, PresentedHostKey key) => HostLinkError(
  HostLinkErrorKind.hostKeyMismatch,
  appL10n.remoteErrFingerprintChanged,
  detail: appL10n.remoteHostKeyMismatchDetail(config.hostKeyFingerprint.toString(), key.fingerprint, key.shortType),
);

/// SSH remote host: connect → verify host key → start/reuse `dsh web` →
/// local forward → DshClient login; then keepalive and reconnect.
///
/// Managed DSH listens on loopback. An existing DSH can live on another
/// machine reachable by the SSH host. Its HTTP authority follows that destination.
class SshHostLink implements HostLink {
  SshHostLink({
    required this._config,
    required this._loadSecrets,
    this.promptHostKey,
    this.pinHostKey,
    this.hasRunningAgentHost,
    SshTransportFactory? transportFactory,
    DshClientConnector? connectClient,
    Stream<void>? kicks,
    Backoff? backoff,
    this.remoteEnvironment = const {},
    this.keepAliveInterval = const Duration(seconds: 15),
    this.keepAliveTimeout = const Duration(seconds: 10),
    this.tunnelProbeTimeout = const Duration(seconds: 10),
    this.retryFirstOpen = true,
  }) : _transportFactory = transportFactory ?? IsolatedSshTransport.connect,
       _connectClient = connectClient == null
           ? _defaultConnector
           : ((uri, ep) => connectClient(baseUri: uri, token: ep.token, hostHeader: ep.authority)),
       _backoff = backoff ?? Backoff() {
    _kickSub = kicks?.listen((_) => kick());
  }

  SshHostConfig _config;
  final Future<SshSecrets> Function() _loadSecrets;
  final HostKeyPrompter? promptHostKey;
  final HostKeyPinner? pinHostKey;
  Future<bool> Function()? hasRunningAgentHost;
  final SshTransportFactory _transportFactory;
  final Future<DshClient> Function(Uri, RemoteDshEndpoint) _connectClient;
  final Backoff _backoff;
  final Map<String, String> remoteEnvironment;
  final Duration keepAliveInterval;
  final Duration keepAliveTimeout;

  /// Bounds the initial probe and subsequent forwarded channel opens.
  final Duration tunnelProbeTimeout;

  /// False for "测试连接": report the first failure instead of retrying.
  final bool retryFirstOpen;

  final _statuses = StreamController<HostLinkStatus>.broadcast(sync: true);
  final _clients = StreamController<DshClient>.broadcast();
  final _delay = InterruptibleDelay();
  StreamSubscription<void>? _kickSub;
  StreamSubscription<DshConnectionState>? _muxSub;
  HostLinkStatus _status = HostLinkStatus.idle;

  SshTransport? _transport;
  Completer<void>? _handshake;
  SshTransport? _foregroundProbe;
  Completer<SshTransport>? _ready;
  LocalForwarder? _forwarder;
  RemoteDshEndpoint? _endpoint;
  DshClient? _client;
  Future<DshClient>? _opening;
  Timer? _keepAlive;
  int _missedPings = 0;
  bool _closed = false;
  Future<DshClient>? _recovery;
  bool _needsRelogin = false;
  bool _forceRestart = false;

  SshHostConfig get config => _config;

  /// Takes a rename, Hive toggle, a new working directory or a re-pinned key without
  /// touching the SSH session (a new address or login needs a new link).
  void updateConfig(SshHostConfig next) {
    _config = _config.copyWith(
      name: next.name,
      joinHive: next.joinHive,
      workingDirectory: () => next.workingDirectory,
      hostKeyType: () => next.hostKeyType,
      hostKeyFingerprint: () => next.hostKeyFingerprint,
    );
  }

  // An attach-only host can temporarily serve its independent Agent Host.
  bool _agentsOnly = false;
  bool get hasDsh => _config.dshMode != SshDshMode.none && !_agentsOnly;

  RemoteDshEndpoint? get endpoint => _endpoint;

  /// The live SSH connection, for what else runs on that computer; waits a
  /// while for a reconnect.
  Future<SshTransport> get transport async {
    _checkOpen();
    final current = _transport;
    if (current != null) return current;
    final pending = _ready ??= Completer<SshTransport>();
    return pending.future.timeout(const Duration(seconds: 20));
  }

  /// The local forward port (null before the first tunnel).
  int? get localPort => _forwarder?.port;

  /// Configured working directory with `~` resolved on the remote.
  String? get resolvedWorkingDirectory => RemoteDshBootstrap.absolutePath(_config.workingDirectory, _endpoint?.home);

  @override
  HostLinkStatus get status => _status;

  @override
  DshClient? get currentClient => _status.isConnected ? _client : null;

  @override
  Stream<HostLinkStatus> get statuses => _statuses.stream;

  @override
  Stream<DshClient> get clients => _clients.stream;

  void _emit(HostLinkStatus next) {
    if (_closed && next.phase != HostLinkPhase.idle) return;
    _status = next;
    _statuses.add(next);
  }

  @override
  Future<DshClient> open() {
    if (_closed) return Future.error(StateError('link closed'));
    final client = _client;
    if (client != null && _status.isConnected) return Future.value(client);
    final pending = _recovery ?? _opening;
    if (pending != null) return pending;
    // A synchronous status observer can open the same host while we publish the first step.
    final result = Completer<DshClient>();
    _opening = result.future;
    result.complete(_openFirst().whenComplete(() => _opening = null));
    return result.future;
  }

  Future<DshClient> _openFirst() async {
    _backoff.reset();
    _emit(const HostLinkStatus(HostLinkPhase.connecting, step: HostLinkStep.connect));
    try {
      return await _connectOnce();
    } on HostLinkError catch (e) {
      if (!e.retryable || !retryFirstOpen) {
        _fail(e);
        rethrow;
      }
      return _recover(e);
    } catch (e) {
      final error = HostLinkError(
        HostLinkErrorKind.other,
        appL10n.commonConnectionFailed,
        detail: '$e',
        retryable: true,
      );
      if (!retryFirstOpen) {
        _fail(error);
        throw error;
      }
      return _recover(error);
    }
  }

  void _fail(HostLinkError error) {
    if (retryFirstOpen && _transport != null && !_transport!.isClosed && _isDshOnlyFailure(error)) {
      _teardownDsh();
    } else {
      _teardownTransport();
    }
    _emit(HostLinkStatus(HostLinkPhase.failed, step: _status.step, completed: _status.completed, error: error));
  }

  static bool _isDshOnlyFailure(HostLinkError error) => switch (error.kind) {
    HostLinkErrorKind.dshNotFound ||
    HostLinkErrorKind.dshStartFailed ||
    HostLinkErrorKind.dshTimeout ||
    HostLinkErrorKind.loginFailed => true,
    HostLinkErrorKind.tunnelFailed => error.diagnosticCode != HostLinkDiagnosticCode.sshTunnelTimedOut,
    _ => false,
  };

  void _checkOpen() {
    if (_closed) throw StateError('link closed');
  }

  /// One full attempt. Reuses the forwarder and, when the remote endpoint is
  /// unchanged, the existing DshClient.
  Future<DshClient> _connectOnce() async {
    final restart = _forceRestart;
    _forceRestart = false; // One explicit action authorizes only this attempt, even if SSH fails.
    var step = _status.withStep(HostLinkStep.connect);
    void at(HostLinkStep s, {String? detail}) {
      step = step.withStep(s, detail: detail);
      _emit(step);
    }

    final existing = _transport;
    final SshTransport transport;
    SshSecrets? secrets;
    if (existing != null && !existing.isClosed) {
      transport = existing;
    } else {
      if (existing != null) _clearTransport(existing);
      at(HostLinkStep.connect, detail: _config.address);
      secrets = await _loadSecrets();
      _checkOpen();
      Future<bool> verify(PresentedHostKey key) async {
        if (_closed) return false;
        at(HostLinkStep.verifyHostKey, detail: '${key.shortType} ${key.fingerprint}');
        switch (checkHostKey(_config, key)) {
          case HostKeyVerdict.trusted:
            return true;
          case HostKeyVerdict.mismatch:
            throw hostKeyMismatchError(_config, key);
          case HostKeyVerdict.unknown:
            final prompt = promptHostKey;
            if (prompt == null) {
              throw HostLinkError(
                HostLinkErrorKind.hostKeyUnverified,
                appL10n.remoteErrFingerprintUnconfirmed,
                detail: '${key.shortType} ${key.fingerprint}',
              );
            }
            final ok = await prompt(HostKeyPrompt(hostName: _config.name, address: _config.address, key: key));
            if (_closed) return false;
            if (!ok) {
              throw HostLinkError(HostLinkErrorKind.hostKeyRejected, appL10n.remoteHostTrustCancelled);
            }
            _config = _config.copyWith(hostKeyType: () => key.type, hostKeyFingerprint: () => key.fingerprint);
            await pinHostKey?.call(key);
            if (_closed) return false;
            return true;
        }
      }

      // Only cancel a connection still being opened. A managed stop borrows
      // the installed transport after retiring the rest of this link.
      final handshake = _handshake = Completer<void>();
      try {
        transport = await _transportFactory(SshConnectParams.of(_config, secrets, cancelled: handshake.future), verify);
      } finally {
        _handshake = null;
      }
      if (_closed) {
        transport.close();
        throw StateError('link closed');
      }
      // Publish the verified SSH connection immediately so AgentHostLink does not wait on DSH.
      _installTransport(transport);
    }
    if (_config.dshMode == SshDshMode.none) {
      return _useAgentsOnly();
    }
    at(HostLinkStep.startDsh, detail: appL10n.remoteCheckingDsh);
    try {
      final RemoteDshEndpoint endpoint;
      if (_config.dshMode == SshDshMode.attachOnly) {
        final file = _config.attachTokenFile;
        final token = file == null
            ? (secrets ?? await _loadSecrets()).attachToken?.trim()
            : await _tokenFromFile(transport, file);
        _checkOpen();
        if (_config.remotePort < 1 || _config.remotePort > 65535 || token == null || token.isEmpty) {
          throw HostLinkError(HostLinkErrorKind.loginFailed, appL10n.remoteErrAttachSettings);
        }
        // Attach-only never runs DSH bootstrap commands or touches managed DSH state.
        endpoint = RemoteDshEndpoint(host: _config.remoteHost, port: _config.remotePort, token: token, reused: true);
      } else {
        endpoint =
            await RemoteDshBootstrap(
              transport,
              launchCommand: _config.launchCommand,
              joinHive: _config.joinHive,
              workingDirectory: _config.workingDirectory,
              environment: remoteEnvironment,
            ).ensureRunning(
              forceRestart: restart,
              canResume: _resumeSharedSession(),
              onDetail: (d) => at(HostLinkStep.startDsh, detail: d),
            );
      }
      _checkOpen();

      at(HostLinkStep.tunnel, detail: endpoint.authority);
      try {
        // Destroy a late channel too: Future.timeout does not cancel the
        // underlying SSH channel-open request.
        await transport
            .openTunnel(endpoint.host, endpoint.port)
            .then((channel) => channel.destroy())
            .timeout(tunnelProbeTimeout);
      } catch (e) {
        throw HostLinkError(
          HostLinkErrorKind.tunnelFailed,
          appL10n.remoteErrDshPort,
          detail: '$e',
          retryable: _config.dshMode == SshDshMode.managed,
          diagnosticCode: e is TimeoutException
              ? HostLinkDiagnosticCode.sshTunnelTimedOut
              : e is TunnelRefused
              ? HostLinkDiagnosticCode.sshTunnelRefused
              : HostLinkDiagnosticCode.sshTunnelFailed,
        );
      }
      _checkOpen();
      if (transport.isClosed) throw _transportEnded;
      final previous = _endpoint;
      _endpoint = endpoint;
      if (_forwarder == null) {
        final forwarder = await LocalForwarder.bind(_openChannel);
        if (_closed) {
          await forwarder.close();
          throw StateError('link closed');
        }
        _forwarder = forwarder;
      }

      at(HostLinkStep.login);
      final client = await _ensureClient(endpoint, previous);
      _checkOpen();
      _emit(
        HostLinkStatus(
          HostLinkPhase.connected,
          completed: HostLinkStep.values.toSet(),
          detail: _config.dshMode == SshDshMode.attachOnly
              ? appL10n.remoteDshAttached
              : endpoint.reused
              ? appL10n.remoteDshReused
              : appL10n.remoteDshStarted,
        ),
      );
      _startKeepAlive();
      return client;
    } catch (e) {
      if (e is HostLinkError && _isDshOnlyFailure(e) && !_closed && !transport.isClosed) {
        _forwarder?.dropConnections();
        final probe = hasRunningAgentHost;
        if (retryFirstOpen && _config.dshMode == SshDshMode.attachOnly && probe != null) {
          // Failure to find an independent host must preserve the original DSH error.
          final ready = await probe().catchError((_) => false);
          _checkOpen();
          if (transport.isClosed) throw _transportEnded;
          if (ready) return _useAgentsOnly(e);
        }
      } else if (identical(_transport, transport)) {
        _teardownTransport();
      } else {
        transport.close();
      }
      rethrow;
    }
  }

  Future<String> _tokenFromFile(SshTransport transport, String path) async {
    if (transport is SshTokenFileTransport) {
      try {
        final line = (await transport.readTokenFile(path).timeout(tunnelProbeTimeout)).trim();
        if (line.isNotEmpty && !line.contains(RegExp(r'\s'))) return line;
      } catch (_) {
        // Neither SFTP errors nor decoding failures should expose the path or file contents.
      }
    }
    throw HostLinkError(HostLinkErrorKind.loginFailed, appL10n.remoteErrAttachTokenFile);
  }

  DshClient _useAgentsOnly([HostLinkError? dshError]) {
    _endpoint = null;
    if (!_agentsOnly) {
      _agentsOnly = true;
      unawaited(_muxSub?.cancel());
      _muxSub = null;
      // Never reuse a DSH client with a stale session or a live mux.
      final previous = _client;
      final client = _client = DshClient(DshConnection(Uri(scheme: 'http', host: '127.0.0.1', port: 0)));
      if (previous != null) {
        _clients.add(client);
        unawaited(previous.close().catchError((_) {}));
      }
    }
    _emit(
      HostLinkStatus(
        HostLinkPhase.connected,
        completed: dshError == null ? HostLinkStep.values.toSet() : _status.completed,
        detail: appL10n.remoteAgentsOnlyConnected,
        error: dshError,
      ),
    );
    _startKeepAlive();
    return _client!;
  }

  Future<bool> Function(DshLaunchUrl)? _resumeSharedSession() {
    final previous = _endpoint;
    final client = _client;
    if (previous == null || previous.managed || _needsRelogin || client == null) return null;
    if (client.carrier is! DshHttpCarrier || !client.connection.hasCookie) return null;
    return (launch) async {
      if (launch.baseUri.authority != previous.authority || launch.token != previous.token) return false;
      // A different service can inherit a stale listener's port and answer
      // GET / with 200. Only an authenticated DSH ready frame proves reuse.
      client.connection.resetHttpPool();
      client.mux.reconnect();
      try {
        await client.mux.ready(timeout: tunnelProbeTimeout);
        return !_needsRelogin;
      } on DshTransportException catch (error) {
        _checkOpen();
        // A busy server or an authenticated index with a stalled stream
        // needs another handshake, not another entry in the login journal.
        final cause = error.cause;
        final retry = cause is DshHttpException
            ? cause.statusCode >= 500
            : await client.connection.checkHealth(timeout: tunnelProbeTimeout) == DshHealth.ok;
        if (retry) throw _tunnelFailure(error);
        return false;
      } on DshException {
        _checkOpen();
        return false;
      }
    };
  }

  HostLinkError _tunnelFailure(DshException e) => HostLinkError(
    HostLinkErrorKind.tunnelFailed,
    appL10n.remoteErrDshTunnel,
    detail: '$e',
    retryable: _config.dshMode == SshDshMode.managed,
  );

  Future<DshClient> _ensureClient(RemoteDshEndpoint endpoint, RemoteDshEndpoint? previous) async {
    final existing = _client;
    final sameServer = previous != null && previous.authority == endpoint.authority && previous.token == endpoint.token;
    final DshClient client;
    try {
      if (existing != null && sameServer && !_needsRelogin && endpoint.loginCookie == null) {
        if (endpoint.managed || _config.dshMode == SshDshMode.attachOnly) {
          existing.mux.reconnect();
        } else {
          // The shared stream may have closed during the SSH port check.
          await existing.mux.ready(timeout: tunnelProbeTimeout);
        }
        return existing;
      }
      // The forwarder already targets this endpoint. Until login succeeds
      // the retained client still belongs to the previous DSH process.
      _needsRelogin = true;
      client = await _connectClient(Uri(scheme: 'https', host: '127.0.0.1', port: _forwarder!.port), endpoint);
    } on DshHttpException catch (e) {
      throw HostLinkError.dshHandshake(e, retryable: _config.dshMode == SshDshMode.managed);
    } on DshException catch (e) {
      throw _tunnelFailure(e);
    }
    // SSH can disappear after the last login bytes arrive. Its done callback
    // cannot start recovery while this attempt is still connecting.
    if (_closed || _transport?.isClosed != false) {
      await client.close().catchError((_) {});
      _checkOpen();
      throw _transportEnded;
    }
    _needsRelogin = false;
    _agentsOnly = false;
    _client = client;
    _watchMux(client);
    if (existing != null) {
      _clients.add(client);
      unawaited(existing.close().catchError((_) {}));
    }
    return client;
  }

  void _watchMux(DshClient client) {
    unawaited(_muxSub?.cancel());
    _muxSub = client.mux.states.listen((state) {
      if (state == DshConnectionState.unauthorized && identical(client, _client)) {
        _needsRelogin = true;
        _lostDsh(HostLinkError(HostLinkErrorKind.loginFailed, appL10n.remoteErrDshSignInExpired, retryable: true));
      }
    });
  }

  /// SSH answers but the mux cannot get through: reconnect if the DSH port
  /// stops answering. Managed mode can replace a dead process; attach-only
  /// reconnects to the same endpoint without starting anything.
  Future<void> _probeDsh() async {
    final transport = _transport;
    final endpoint = _endpoint;
    if (transport == null || endpoint == null || !_status.isConnected) return;
    try {
      // A channel that opens after the timeout is still closed.
      final probe = transport.openTunnel(endpoint.host, endpoint.port).then((channel) => channel.destroy());
      await probe.timeout(const Duration(seconds: 5));
    } catch (_) {
      // Restarting the engine replaces the endpoint even when SSH stays up.
      if (!identical(transport, _transport) || !identical(endpoint, _endpoint)) return;
      _backoff.reset();
      _lostDsh(HostLinkError(HostLinkErrorKind.dshStartFailed, appL10n.remoteErrDshStopped, retryable: true));
    }
  }

  HostLinkError get _transportEnded => HostLinkError(
    HostLinkErrorKind.unreachable,
    appL10n.remoteErrSshDisconnected,
    retryable: true,
    diagnosticCode: HostLinkDiagnosticCode.sshTransportEnded,
  );

  void _installTransport(SshTransport transport) {
    _transport = transport;
    _ready?.complete(transport);
    _ready = null;
    unawaited(
      transport.done.then((_) {
        if (!identical(_transport, transport)) return;
        if (_status.phase == HostLinkPhase.connected) {
          _lost(_transportEnded);
        } else {
          _clearTransport(transport);
        }
      }),
    );
  }

  void _teardownDsh() {
    _keepAlive?.cancel();
    _keepAlive = null;
    _forwarder?.dropConnections();
  }

  void _clearTransport(SshTransport transport) {
    if (!identical(_transport, transport)) return;
    _transport = null;
    transport.close();
  }

  void _teardownTransport() {
    _teardownDsh();
    final transport = _transport;
    if (transport != null) _clearTransport(transport);
  }

  /// Channels for the forwarder: waits (bounded) for a live SSH connection.
  Future<TunnelChannel> _openChannel() async {
    final transport = _transport ?? await this.transport;
    _checkOpen();
    final endpoint = _endpoint;
    if (endpoint == null) throw StateError('no remote endpoint yet');
    var abandoned = false;
    try {
      return await transport
          .openTunnel(endpoint.host, endpoint.port)
          .then((channel) {
            if (abandoned || _closed || !identical(transport, _transport)) {
              channel.destroy();
              throw StateError('SSH channel no longer active');
            }
            return channel;
          })
          .timeout(tunnelProbeTimeout);
    } catch (_) {
      // A timeout does not cancel the SSH request: dispose a late success.
      abandoned = true;
      rethrow;
    }
  }

  void _startKeepAlive() {
    _keepAlive?.cancel();
    _missedPings = 0;
    _keepAlive = Timer.periodic(keepAliveInterval, (_) => unawaited(_keepAliveTick()));
  }

  Future<void> _keepAliveTick() async {
    if (!await _ping(keepAliveTimeout)) return;
    if (!hasDsh) return;
    final mux = _client?.mux.state;
    if (mux == DshConnectionState.connecting || mux == DshConnectionState.reconnecting) await _probeDsh();
  }

  Future<bool> _ping(Duration timeout, {bool kicked = false}) async {
    final transport = _transport;
    // Resume and connectivity callbacks often arrive together. One probe
    // per transport suffices, even if an old link's ping is still pending.
    if (transport == null || _closed || identical(_foregroundProbe, transport)) return false;
    if (kicked) _foregroundProbe = transport;
    try {
      await transport.ping(timeout: timeout);
      if (!identical(transport, _transport)) return false;
      _missedPings = 0;
      return true;
    } catch (_) {
      // A foreground check can finish after another event has already
      // replaced the connection. Never charge that ping to the new SSH link.
      if (!identical(transport, _transport)) return false;
      if (kicked) {
        _backoff.reset();
        _lost(
          HostLinkError(
            HostLinkErrorKind.unreachable,
            appL10n.remoteErrSshNetworkChanged,
            retryable: true,
            diagnosticCode: HostLinkDiagnosticCode.sshKickProbeFailed,
          ),
        );
      } else if (++_missedPings >= 2) {
        _lost(
          HostLinkError(
            HostLinkErrorKind.unreachable,
            appL10n.remoteErrSshUnresponsive,
            retryable: true,
            diagnosticCode: HostLinkDiagnosticCode.sshKeepaliveMissed,
          ),
        );
      }
      return false;
    } finally {
      if (kicked && identical(_foregroundProbe, transport)) _foregroundProbe = null;
    }
  }

  void _lost(HostLinkError reason) {
    if (_closed || _recovery != null || _status.phase == HostLinkPhase.failed) return;
    if (_status.phase != HostLinkPhase.connected) return;
    _teardownTransport();
    unawaited(_recover(reason).then((_) {}, onError: (_) {}));
  }

  void _lostDsh(HostLinkError reason) {
    if (_closed || _recovery != null || _status.phase == HostLinkPhase.failed) return;
    if (_status.phase != HostLinkPhase.connected) return;
    _teardownDsh();
    unawaited(_recover(reason).then((_) {}, onError: (_) {}));
  }

  /// Reconnect loop with backoff. Resolves with the (possibly new) client.
  Future<DshClient> _recover(HostLinkError reason) {
    final pending = _recovery;
    if (pending != null) return pending;
    // Status listeners can call open() as soon as the retry loop emits.
    final result = Completer<DshClient>();
    _recovery = result.future;
    result.complete(_runRecovery(reason));
    return result.future;
  }

  Future<DshClient> _runRecovery(HostLinkError reason) async {
    var last = reason;
    try {
      while (!_closed) {
        if (_backoff.exhausted) {
          final error = HostLinkError(
            last.kind,
            last.message,
            detail: [if (last.detail != null) last.detail!, appL10n.remoteRetryCount(_backoff.attempt)].join('\n'),
            retryable: true,
            diagnosticCode: last.diagnosticCode,
          );
          _fail(error);
          throw error;
        }
        final delay = _backoff.next();
        _emit(
          HostLinkStatus(
            HostLinkPhase.reconnecting,
            attempt: _backoff.attempt,
            error: last,
            nextRetryAt: DateTime.now().add(delay),
          ),
        );
        await _delay.wait(delay);
        if (_closed) break;
        try {
          final client = await _connectOnce();
          _backoff.reset();
          return client;
        } on HostLinkError catch (e) {
          if (_closed) break;
          if (!e.retryable) {
            _fail(e);
            rethrow;
          }
          last = e;
        } catch (e) {
          if (_closed) break;
          last = HostLinkError(HostLinkErrorKind.other, appL10n.commonConnectionFailed, detail: '$e', retryable: true);
        }
      }
      throw StateError('link closed');
    } finally {
      _recovery = null;
    }
  }

  /// Explicitly replaces the managed process, after the UI has asked for consent.
  Future<DshClient> restartManaged() {
    if (_config.dshMode != SshDshMode.managed) {
      return Future.error(StateError('non-managed SSH host cannot restart DSH'));
    }
    if (_opening != null || _recovery != null) return Future.error(StateError('link is busy'));
    _forceRestart = true;
    _needsRelogin = true;
    _teardownDsh();
    _emit(HostLinkStatus.idle);
    return open();
  }

  /// Retire this link before stopping DSH, so recovery cannot start it again.
  /// Keep the verified SSH transport only for the duration of the stop command.
  Future<bool> stopManaged(RemoteDshEndpoint target) async {
    final transport = _transport;
    final pid = target.pid;
    if (transport == null ||
        !identical(_endpoint, target) ||
        !_status.isConnected ||
        _config.dshMode != SshDshMode.managed ||
        !target.managed ||
        pid == null) {
      return false;
    }
    _transport = null;
    final retiring = close();
    try {
      return await RemoteDshBootstrap(
        transport,
        launchCommand: _config.launchCommand,
        environment: remoteEnvironment,
      ).stopManaged(pid);
    } finally {
      transport.close();
      await retiring;
    }
  }

  /// Kills the current SSH connection as if the network dropped (live tests).
  void debugDropTransport() => _transport?.close();

  @override
  void kick() {
    if (_closed) return;
    switch (_status.phase) {
      case HostLinkPhase.connected:
        // Network changed under us: a quick ping tells whether the socket
        // survived; a dead one triggers reconnect without waiting for the
        // regular keepalive.
        unawaited(_ping(const Duration(seconds: 5), kicked: true));
      case HostLinkPhase.reconnecting:
        _backoff.reset();
        _delay.skip();
      case HostLinkPhase.failed:
        if (_status.error?.retryable ?? false) retry();
      case HostLinkPhase.idle || HostLinkPhase.connecting:
        break;
    }
  }

  @override
  void retry() {
    if (_closed || _status.isBusy && _status.phase != HostLinkPhase.reconnecting) return;
    if (_status.phase == HostLinkPhase.reconnecting) {
      _backoff.reset();
      _delay.skip();
      return;
    }
    if (_status.isConnected && _agentsOnly && _config.dshMode == SshDshMode.attachOnly) {
      _teardownDsh();
      _emit(HostLinkStatus.idle);
    }
    if (_status.phase == HostLinkPhase.connected && hasDsh) unawaited(_probeDsh());
    if (_status.phase == HostLinkPhase.failed || _status.phase == HostLinkPhase.idle) {
      unawaited(open().then((_) {}, onError: (_) {}));
    }
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    _emit(HostLinkStatus.idle);
    _closed = true;
    _handshake?.complete();
    _ready?.completeError(StateError('link closed'));
    _ready = null;
    _delay.cancel();
    await _kickSub?.cancel();
    await _muxSub?.cancel();
    _teardownTransport();
    await _forwarder?.close();
    _forwarder = null;
    final client = _client;
    _client = null;
    if (client != null) await client.close().catchError((_) {});
    await _statuses.close();
    await _clients.close();
  }
}

/// Connects just far enough to read the server's host key, without logging
/// in: used to ask "trust this host?" before a host becomes active.
Future<PresentedHostKey> fetchHostKey(
  SshHostConfig config, {
  SshTransportFactory? transportFactory,
  Future<void>? cancelled,
}) async {
  PresentedHostKey? seen;
  // A dummy password: verification happens before authentication, and the
  // verifier refuses, so nothing is ever sent.
  final params = SshConnectParams(
    host: config.host.trim(),
    port: config.port,
    username: config.user.trim(),
    auth: SshAuthMethod.password,
    secrets: const SshSecrets(password: 'x'),
    cancelled: cancelled,
  );
  try {
    final transport = await (transportFactory ?? IsolatedSshTransport.connect)(params, (key) {
      seen = key;
      return false;
    });
    transport.close();
  } catch (e) {
    if (seen != null) return seen!;
    if (e is HostLinkError) rethrow;
    throw HostLinkError(HostLinkErrorKind.unreachable, appL10n.remoteErrReadFingerprint, detail: '$e', retryable: true);
  }
  if (seen != null) return seen!;
  throw HostLinkError(HostLinkErrorKind.other, appL10n.remoteErrNoFingerprint);
}
