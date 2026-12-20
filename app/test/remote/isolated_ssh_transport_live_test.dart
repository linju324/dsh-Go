// Live end-to-end test for IsolatedSshTransport (background-isolate SSH).
// Opt-in, against any local sshd (see test/remote/live_ssh_test.dart header for
// a throwaway unprivileged sshd recipe):
//
//   DSH_APP_LIVE_SSH=1 DSH_APP_LIVE_SSH_PORT=22422 DSH_APP_LIVE_SSH_USER=root \
//   DSH_APP_LIVE_SSH_KEY=/tmp/dsh-isolated-ssh/id_ed25519 \
//   flutter test test/remote/isolated_ssh_transport_live_test.dart

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dsh_app/remote/link_status.dart';
import 'package:dsh_app/remote/ssh/isolated_ssh_transport.dart';
import 'package:dsh_app/remote/ssh/remote_shell.dart';
import 'package:dsh_app/remote/ssh/ssh_host_config.dart';
import 'package:dsh_app/remote/ssh/ssh_transport.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _until(bool Function() ready) async {
  for (var attempt = 0; attempt < 400; attempt++) {
    if (ready()) return;
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
  fail('The expected SSH event did not arrive.');
}

void main() {
  final env = Platform.environment;
  final enabled = env['DSH_APP_LIVE_SSH'] == '1';
  final skip = enabled ? false : 'set DSH_APP_LIVE_SSH=1 (see file header)';

  late SshHostConfig config;
  late SshSecrets secrets;
  late SshConnectParams params;

  setUpAll(() {
    if (!enabled) return;
    config = SshHostConfig(
      id: 'ssh-live-isolated',
      name: '本机 SSH',
      host: env['DSH_APP_LIVE_SSH_HOST'] ?? '127.0.0.1',
      port: int.parse(env['DSH_APP_LIVE_SSH_PORT'] ?? '22'),
      user: env['DSH_APP_LIVE_SSH_USER'] ?? env['USER']!,
      auth: SshAuthMethod.privateKey,
    );
    secrets = SshSecrets(privateKey: File(env['DSH_APP_LIVE_SSH_KEY']!).readAsStringSync());
    params = SshConnectParams.of(config, secrets);
  });

  test(
    'runs the whole SSH connection off the caller isolate',
    () async {
      PresentedHostKey? seen;
      final transport = await IsolatedSshTransport.connect(params, (key) {
        seen = key;
        return true;
      });
      addTearDown(transport.close);
      expect(seen, isNotNull);
      expect(seen!.fingerprint, startsWith('SHA256:'));
      expect(transport, isA<RemotePlatformShell>());
      expect(transport, isA<RemoteBootstrapShell>());
      expect(transport, isA<SshExecTransport>());
      expect(transport.windowsHost, isFalse);

      await transport.ping();

      final run = await transport.run('printf "hello-run"; printf "err" >&2; exit 3');
      expect(run.exitCode, 3);
      expect(run.stdout, 'hello-run');
      expect(run.stderr, 'err');

      final boot = await transport.runBootstrap('printf "boot-out"', timeout: const Duration(seconds: 10));
      expect(boot.exitCode, 0);
      expect(boot.stdout, contains('boot-out'));

      // Raw exec: stdin backpressure, stdout/stderr bytes, exit code and EOF.
      final channel = await transport.execute('cat; printf "err-line" >&2; exit 7');
      final out = <int>[];
      final err = <int>[];
      final outDone = channel.stdout.listen(out.addAll).asFuture<void>();
      final errDone = channel.stderr.listen(err.addAll).asFuture<void>();
      await channel.write(Uint8List.fromList(utf8.encode('ping-stdin\n')));
      await channel.endStdin();
      await channel.done;
      await Future.wait<void>([outDone, errDone]);
      expect(utf8.decode(out), 'ping-stdin\n');
      expect(utf8.decode(err), 'err-line');
      expect(channel.exitCode, 7);
      expect(channel.exitSignal, isNull);
      await channel.close();

      // Tunnel: a local echo server on the sshd host, reached through direct-tcpip.
      final echo = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(echo.close);
      echo.listen((socket) {
        socket.listen(
          socket.add,
          onDone: () {
            socket.flush().then((_) => socket.close()).catchError((Object _) {});
          },
        );
      });
      final tunnel = await transport.openTunnel('127.0.0.1', echo.port);
      final received = <int>[];
      final tunnelClosed = Completer<void>();
      tunnel.stream.listen(received.addAll, onDone: tunnelClosed.complete, onError: tunnelClosed.completeError);
      await tunnel.write(utf8.encode('echo-through-tunnel'));
      await _until(() => utf8.decode(received, allowMalformed: true) == 'echo-through-tunnel');
      await tunnel.end();
      await tunnelClosed.future.timeout(const Duration(seconds: 10));
      expect(utf8.decode(received), 'echo-through-tunnel');

      transport.close();
      await transport.done.timeout(const Duration(seconds: 10));
      expect(transport.isClosed, isTrue);
    },
    timeout: const Timeout(Duration(seconds: 90)),
    skip: skip,
  );

  test(
    'a refused tunnel keeps its TunnelRefused type across the isolate',
    () async {
      final transport = await IsolatedSshTransport.connect(params, (_) => true);
      addTearDown(transport.close);
      final probe = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      final closedPort = probe.port;
      await probe.close();
      await expectLater(transport.openTunnel('127.0.0.1', closedPort), throwsA(isA<TunnelRefused>()));
    },
    timeout: const Timeout(Duration(seconds: 60)),
    skip: skip,
  );

  test(
    'a host-key rejection from the verify callback keeps its HostLinkError',
    () async {
      Object? failure;
      try {
        await IsolatedSshTransport.connect(
          params,
          (_) => throw const HostLinkError(HostLinkErrorKind.hostKeyMismatch, 'custom mismatch'),
        );
      } catch (error) {
        failure = error;
      }
      expect(failure, isA<HostLinkError>());
      final error = failure! as HostLinkError;
      expect(error.kind, HostLinkErrorKind.hostKeyMismatch);
      expect(error.message, 'custom mismatch');
    },
    timeout: const Timeout(Duration(seconds: 60)),
    skip: skip,
  );
}
