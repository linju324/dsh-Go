// Real drawer UI with in-memory hosts and a fake deletion backend only.
// Never connects to or deletes a user's sessions.
import 'dart:async';

import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_app/state/agent_known_state.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/drawer_view_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/state/image_snapshots.dart';
import 'package:dsh_app/state/read_list_identity.dart';
import 'package:dsh_app/state/reply_versions_state.dart';
import 'package:dsh_app/state/session_deletion_state.dart';
import 'package:dsh_app/state/sessions_state.dart';
import 'package:dsh_app/state/workspaces_state.dart';
import 'package:dsh_app/ui/chat/composer.dart';
import 'package:dsh_app/ui/remote/agent_engine_bar.dart';
import 'package:dsh_app/ui/settings/settings_widgets.dart';
import 'package:dsh_app/ui/shell/drawer/selection_bars.dart';
import 'package:dsh_app/ui/shell/drawer/session_deletion.dart';
import 'package:dsh_app/ui/shell/drawer/session_tile.dart';
import 'package:dsh_app/ui/shell/home_shell.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../drawer/support.dart';
import '../shell/golden_harness.dart';
import '../workspace/support.dart';
import 'read_list_refresh_test.dart'
    show SwitchConnection, SwitchIdentity, switchConnectionProvider, switchIdentityProvider;

class _NoSnapshots extends ImageSnapshots {
  @override
  Future<void> removeSession(String host, String sessionId) async {}
}

class _DeletionBackend implements SessionDeletionBackend {
  final hosts = <DshClient, DrawerHost>{};
  final calls = <({DshClient client, String id})>[];
  final failures = <String, String>{};
  final blockers = <String, String>{};
  bool available = true;
  Object? supportError;
  Completer<bool>? supportReply;
  Completer<void>? firstDeleteReply;

  @override
  Future<bool> supported(DshClient client) async {
    if (supportError case final error?) throw error;
    if (supportReply != null) return supportReply!.future;
    return available;
  }

  @override
  Future<void> delete(DshClient client, String sessionId) async {
    calls.add((client: client, id: sessionId));
    if (calls.length == 1 && firstDeleteReply != null) await firstDeleteReply!.future;
    final code = failures[sessionId];
    if (code == 'connection-lost') throw const DshClosedException('controlled fake transport loss');
    if (code == 'protocol-error') throw const DshProtocolException('controlled fake protocol error');
    if (code != null) {
      throw DshRemoteException(code, 'controlled fake rejection', {'blocker': ?blockers[sessionId]});
    }
    final host = hosts[client]!;
    // Only a test fixture list is modified, not a file or real backend.
    host.sessions.removeWhere((row) => row['sessionId'] == sessionId);
  }
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 450));
  await tester.pump(const Duration(milliseconds: 450));
}

DrawerHost _host(String name) {
  final host = DrawerHost();
  final now = DateTime(2026, 10, 28, 10);
  host.seedSession('s1', '$name first', now);
  host.seedSession('s2', '$name second', now.subtract(const Duration(seconds: 1)));
  host.seedSession('running', '$name running', now.subtract(const Duration(seconds: 2)), running: true);
  host.seedWorkspace('/root/$name', sessionIds: ['s1', 's2', 'running']);
  return host;
}

Future<({DrawerHost host, HostConnection connection, ProviderContainer container, _DeletionBackend backend})> _start(
  WidgetTester tester, {
  _DeletionBackend? backend,
  bool showChat = false,
  bool animations = false,
  bool switchIdentity = false,
}) async {
  SharedPreferences.setMockInitialValues({});
  final host = _host('A');
  final connection = workspaceHost(host);
  addTearDown(connection.client.close);
  final fake = backend ?? _DeletionBackend();
  fake.hosts[connection.client] = host;
  usePhoneSurface(tester);
  await tester.pumpWidget(
    goldenApp(
      brightness: Brightness.light,
      animations: animations,
      home: HomeShell(chatBuilder: showChat ? null : (_) => const SizedBox.expand(), initiallyOpen: true),
      overrides: [
        ...workspaceOverrides(host, current: 's1', prefs: const WorkspacePrefs(loaded: true)).skip(1),
        switchConnectionProvider.overrideWith(() => SwitchConnection(connection)),
        activeConnectionProvider.overrideWith((ref) => ref.watch(switchConnectionProvider)),
        if (switchIdentity) ...[
          switchIdentityProvider.overrideWith(() => SwitchIdentity(const ReadListIdentity('a'))),
          readListIdentityProvider.overrideWith((ref) => ref.watch(switchIdentityProvider)),
        ],
        sessionDeletionBackendProvider.overrideWithValue(fake),
        imageSnapshotsProvider.overrideWithValue(_NoSnapshots()),
      ],
    ),
  );
  await _settle(tester);
  final container = ProviderScope.containerOf(tester.element(find.byType(HomeShell)));
  return (host: host, connection: connection, container: container, backend: fake);
}

Finder _tile(String title) => find.widgetWithText(SessionTile, title);
Finder get _deleteAction => find.byKey(const ValueKey('session-delete-action'));
SettingsTile _deleteTile(WidgetTester tester) => tester.widget(_deleteAction);

/// [text] in the failure row of session [id].
Finder _failure(String id, String text) =>
    find.descendant(of: find.byKey(ValueKey('session-delete-failure-$id')), matching: find.textContaining(text));
Finder get _confirmation => find.byKey(const ValueKey('session-delete-confirmation'));
Finder get _confirm => find.byKey(const ValueKey('session-delete-confirm'));

Future<void> _singleConfirmation(WidgetTester tester) async {
  await tester.longPress(_tile('A first'));
  await _settle(tester);
  await tester.ensureVisible(_deleteAction);
  await tester.tap(_deleteAction);
  await _settle(tester);
  expect(_confirmation, findsOneWidget);
}

Future<void> _bulkConfirmation(WidgetTester tester, ProviderContainer container) async {
  container.read(drawerSelectionProvider.notifier).start('s1');
  container.read(drawerSelectionProvider.notifier).toggle('s2');
  await _settle(tester);
  await tester.tap(find.descendant(of: find.byType(SelectionActionBar), matching: find.text('删除')));
  await _settle(tester);
  expect(_confirmation, findsOneWidget);
}

Future<HostConnection> _switchToB(WidgetTester tester, ProviderContainer container, _DeletionBackend backend) async {
  final host = _host('B');
  final connection = workspaceHost(host, local: false);
  addTearDown(connection.client.close);
  backend.hosts[connection.client] = host;
  container.read(switchConnectionProvider.notifier).set(connection);
  container.read(activeHostProvider.notifier).select(HostRef.ssh('pc'));
  await _settle(tester);
  return connection;
}

void main() {
  testWidgets('switching engines in the drawer retires DSH selection even after returning', (tester) async {
    addTearDown(AgentBackendChoiceController.resetPreload);
    final fixture = await _start(tester);
    final container = fixture.container;
    container.read(knownAgentsProvider.notifier).keep(const [
      AgentBackendInfo(id: 'codex', label: 'Codex', installed: true, acp: false),
    ]);
    container.read(drawerSelectionProvider.notifier).start('s1');
    await _settle(tester);
    expect(find.byType(SelectionActionBar), findsOneWidget);
    final engineBar = find.byType(AgentEngineBar);
    await tester.tap(find.descendant(
      of: engineBar,
      matching: find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'Codex'),
    ));

    await _settle(tester);
    expect(container.read(activeAgentBackendProvider), 'codex');
    expect(_tile('A first'), findsNothing);
    expect(find.byType(SelectionActionBar), findsNothing);
    expect(find.byType(DrawerSelectionHeader), findsNothing);
    expect(container.read(drawerSelectionProvider), isNull);
    await tester.tap(find.descendant(
      of: engineBar,
      matching: find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'DSH'),
    ));

    await _settle(tester);
    expect(_tile('A first'), findsOneWidget);
    expect(container.read(drawerSelectionProvider), isNull);
    expect(fixture.backend.calls, isEmpty);
  });

  testWidgets('a bulk confirmation loses consent across an engine switch with reused IDs', (tester) async {
    addTearDown(AgentBackendChoiceController.resetPreload);
    final fixture = await _start(tester);
    final container = fixture.container;
    await _bulkConfirmation(tester, container);
    final engines = container.read(agentBackendChoiceProvider.notifier);
    await engines.select('codex');
    await _settle(tester);
    expect(container.read(activeAgentBackendProvider), 'codex');
    expect(tester.widget<FilledButton>(_confirm).onPressed, isNull);
    await engines.select(null);
    await _settle(tester);
    expect(container.read(drawerSelectionProvider), isNull);
    container.read(drawerSelectionProvider.notifier).start('s1');
    container.read(drawerSelectionProvider.notifier).toggle('s2');
    final replacement = container.read(drawerSelectionProvider);
    await _settle(tester);
    expect(tester.widget<FilledButton>(_confirm).onPressed, isNull);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.backend.calls, isEmpty);
    expect(container.read(drawerSelectionProvider), same(replacement));
  });

  testWidgets('a pending bulk move cannot file a replacement selection after changing engine', (tester) async {
    addTearDown(AgentBackendChoiceController.resetPreload);
    final fixture = await _start(tester);
    final container = fixture.container;
    await container.read(drawerViewProvider.notifier).createFolder('工作');
    container.read(drawerSelectionProvider.notifier).start('s1');
    await _settle(tester);
    await tester.tap(find.descendant(of: find.byType(SelectionActionBar), matching: find.text('移到文件夹')));
    await _settle(tester);
    final engines = container.read(agentBackendChoiceProvider.notifier);
    await engines.select('codex');
    await _settle(tester);
    await engines.select(null);
    await _settle(tester);
    container.read(drawerSelectionProvider.notifier).start('s1');
    final replacement = container.read(drawerSelectionProvider);
    await tester.tap(find.text('工作').last);
    await _settle(tester);
    expect(container.read(drawerViewProvider).folderOf, isEmpty);
    expect(container.read(drawerSelectionProvider), same(replacement));
  });

  testWidgets('replacing the client under the same host retires selection before bulk delete', (tester) async {
    final fixture = await _start(tester);
    final container = fixture.container;
    final selection = container.read(drawerSelectionProvider.notifier);
    selection.start('s1');
    selection.toggle('s2');
    await _settle(tester);
    final other = _host('B');
    final replacement = workspaceHost(other);
    addTearDown(replacement.client.close);
    fixture.backend.hosts[replacement.client] = other;
    container.read(switchConnectionProvider.notifier).set(replacement);
    await _settle(tester);
    expect(_tile('B first'), findsOneWidget);
    expect(container.read(drawerSelectionProvider), isNull);
    expect(find.byType(SelectionActionBar), findsNothing);
    expect(fixture.backend.calls, isEmpty);
  });

  testWidgets('selection survives reconnect and lost proof, not an account change on the same client', (tester) async {
    final fixture = await _start(tester, switchIdentity: true);
    final container = fixture.container;
    final account = container.read(switchIdentityProvider.notifier);
    container.read(drawerSelectionProvider.notifier).start('s1');
    final selected = container.read(drawerSelectionProvider);
    account.set(null);
    fixture.connection.client.mux.reconnect();
    await _settle(tester);
    account.set(const ReadListIdentity('a'));
    await _settle(tester);
    expect(container.read(drawerSelectionProvider), same(selected));
    account.set(const ReadListIdentity('b'));
    await _settle(tester);
    expect(container.read(drawerSelectionProvider), isNull);
    expect(find.byType(SelectionActionBar), findsNothing);
  });

  testWidgets('the old action sheet cannot archive a different host’s same-ID chat', (tester) async {
    final fixture = await _start(tester);
    await tester.longPress(_tile('A first'));
    await _settle(tester);
    final other = await _switchToB(tester, fixture.container, fixture.backend);
    await tester.ensureVisible(find.text('归档'));
    await tester.tap(find.text('归档'));
    await _settle(tester);
    expect(_tile('B first'), findsOneWidget);
    await tester.pump(SessionsController.archiveUndoWindow);
    await _settle(tester);
    expect(fixture.backend.hosts[other.client]!.argsOf('workspace/archiveSession'), isEmpty);
    expect(fixture.host.argsOf('workspace/archiveSession'), isEmpty);
  });

  testWidgets('undoing a move never unfiles a different host’s same-ID chat', (tester) async {
    final fixture = await _start(tester);
    final container = fixture.container;
    await container.read(drawerViewProvider.notifier).createFolder('工作');
    await _settle(tester);
    await tester.longPress(_tile('A first'));
    await _settle(tester);
    await tester.tap(find.text('移到文件夹'));
    await _settle(tester);
    await tester.tap(find.text('工作').last);
    await _settle(tester);
    expect(find.text('已移到「工作」'), findsOneWidget);
    await _switchToB(tester, container, fixture.backend);
    final folder = await container.read(drawerViewProvider.notifier).createFolder('B own folder', sessionIds: ['s1']);
    await _settle(tester);
    expect(container.read(drawerViewProvider).folderOf, {'s1': folder});
    await tester.tap(find.text('撤销'));
    await _settle(tester);
    expect(container.read(drawerViewProvider).folderOf, {'s1': folder});
  });

  testWidgets('swipe shortcuts disappear when another host shows the same session id', (tester) async {
    final fixture = await _start(tester);
    await tester.drag(_tile('A first'), const Offset(100, 0));
    await _settle(tester);
    final delete = find.byKey(const ValueKey('swipe-delete'));
    expect(delete, findsOneWidget);
    await _switchToB(tester, fixture.container, fixture.backend);
    expect(_tile('B first'), findsOneWidget);
    expect(delete, findsNothing);
    expect(fixture.backend.calls, isEmpty);
  });

  testWidgets('swiping a session exposes actions without deleting until confirmed', (tester) async {
    final fixture = await _start(tester);
    final delete = find.byKey(const ValueKey('swipe-delete'));
    await tester.drag(_tile('A first'), const Offset(100, 0));
    await _settle(tester);
    expect(delete.hitTestable(), findsOneWidget);
    expect(fixture.backend.calls, isEmpty);
    await tester.dragFrom(tester.getCenter(_tile('A first')), const Offset(-96, 0));
    await _settle(tester);
    expect(delete, findsNothing);
    await tester.drag(_tile('A first'), const Offset(100, 0));
    await _settle(tester);
    await tester.tap(delete);
    await _settle(tester);
    expect(_confirmation, findsOneWidget);
    expect(fixture.backend.calls, isEmpty);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.backend.calls.map((call) => call.id), ['s1']);
    expect(_tile('A second'), findsOneWidget);
    expect(fixture.host.argsOf('workspace/archiveSession'), isEmpty);
  });

  for (final running in [true, false]) {
    testWidgets('swipe delete respects running sessions and host capability (running=$running)', (tester) async {
      final fixture = await _start(tester, backend: _DeletionBackend()..available = running);
      await tester.drag(_tile(running ? 'A running' : 'A first'), const Offset(100, 0));
      await _settle(tester);
      final button = tester.widget<IconButton>(find.byKey(const ValueKey('swipe-delete')));
      expect(button.onPressed, isNull);
      expect(button.tooltip, contains(running ? '停止' : '不支持'));
      expect(fixture.backend.calls, isEmpty);
    });
  }

  testWidgets('long press keeps archive, names chat, warns about retained data, and cancel sends nothing', (
    tester,
  ) async {
    final fixture = await _start(tester);
    await tester.longPress(_tile('A first'));
    await _settle(tester);
    expect(find.text('归档'), findsOneWidget);
    await tester.ensureVisible(_deleteAction);
    await tester.tap(_deleteAction);
    await _settle(tester);
    expect(find.text('永久删除「A first」？'), findsOneWidget);
    expect(find.textContaining('无法撤销'), findsOneWidget);
    expect(find.textContaining('文件、分叉对话和共享附件会保留'), findsOneWidget);
    await tester.tap(find.descendant(of: _confirmation, matching: find.text('取消')));
    await _settle(tester);
    expect(fixture.backend.calls, isEmpty);
    expect(fixture.host.argsOf('workspace/archiveSession'), isEmpty);
    expect(_tile('A first'), findsOneWidget);
  });

  const includeVersions = ValueKey('session-delete-include-versions');

  testWidgets('#3034 removing other versions is explicit, reversible until confirmation and scoped to one group', (
    tester,
  ) async {
    final fixture = await _start(tester);
    await fixture.container
        .read(replyVersionsProvider.notifier)
        .recordFork(HostRef.local, parentSessionId: 's1', parentPromptSeq: 1, childSessionId: 's2', childPromptSeq: 2);
    await _settle(tester);
    await _singleConfirmation(tester);
    final option = find.byKey(includeVersions);
    expect(tester.widget<SettingsSwitchTile>(option).value, isFalse);
    await tester.tap(option);
    await _settle(tester);
    expect(find.text('永久删除 2 个对话？'), findsOneWidget);
    expect(find.descendant(of: _confirmation, matching: find.textContaining('A second')), findsOneWidget);
    expect(find.textContaining('只删除所选版本'), findsNothing);
    expect(fixture.backend.calls, isEmpty);
    await tester.tap(option);
    await _settle(tester);
    expect(find.text('永久删除「A first」？'), findsOneWidget);
    // Even a sibling that joins before the box is checked again was never
    // offered in this confirmation. It must neither block nor join the batch.
    await fixture.container
        .read(replyVersionsProvider.notifier)
        .recordFork(
          HostRef.local,
          parentSessionId: 's2',
          parentPromptSeq: 2,
          childSessionId: 'running',
          childPromptSeq: 3,
        );
    await _settle(tester);
    await tester.tap(option);
    await _settle(tester);
    expect(find.text('永久删除 2 个对话？'), findsOneWidget);
    expect(find.descendant(of: _confirmation, matching: find.textContaining('A running')), findsNothing);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.backend.calls.map((e) => e.id), ['s1', 's2']);
    expect(_tile('A running'), findsOneWidget);
    expect(_tile('A second'), findsNothing);
  });

  testWidgets('#3034 a running sibling cannot be swept into a permanent deletion', (tester) async {
    final fixture = await _start(tester);
    await fixture.container
        .read(replyVersionsProvider.notifier)
        .recordFork(
          HostRef.local,
          parentSessionId: 's1',
          parentPromptSeq: 1,
          childSessionId: 'running',
          childPromptSeq: 2,
        );
    await _settle(tester);
    await _singleConfirmation(tester);
    final option = find.byKey(includeVersions);
    await tester.tap(option);
    await _settle(tester);
    expect(tester.widget<FilledButton>(_confirm).onPressed, isNull);
    expect(find.textContaining('请先停止'), findsOneWidget);
    await tester.tap(option);
    await _settle(tester);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.backend.calls.map((e) => e.id), ['s1']);
  });

  for (final firstFails in [true, false]) {
    testWidgets('retry selection includes only visible failed versions (first fails: $firstFails)', (tester) async {
      final backend = _DeletionBackend()..failures['s2'] = 'session-related';
      if (firstFails) backend.failures['s1'] = 'session-related';
      final fixture = await _start(tester, backend: backend);
      await fixture.container
          .read(replyVersionsProvider.notifier)
          .recordFork(
            HostRef.local,
            parentSessionId: 's1',
            parentPromptSeq: 1,
            childSessionId: 's2',
            childPromptSeq: 2,
          );
      await _settle(tester);
      fixture.container.read(drawerSelectionProvider.notifier).start('s1');
      await _settle(tester);
      await tester.tap(find.descendant(of: find.byType(SelectionActionBar), matching: find.text('删除')));
      await _settle(tester);
      await tester.tap(find.byKey(includeVersions));
      await _settle(tester);
      await tester.tap(_confirm);
      await _settle(tester);
      expect(backend.calls.map((call) => call.id), ['s1', 's2']);
      expect(find.byKey(const ValueKey('session-delete-failures')), findsOneWidget);
      expect(_tile('A first'), firstFails ? findsOneWidget : findsNothing);
      expect(_tile('A second'), firstFails ? findsNothing : findsOneWidget);
      expect(fixture.container.read(drawerSelectionProvider), {firstFails ? 's1' : 's2'});
    });
  }

  testWidgets('ungrouped versions are separate targets and do not offer a hidden batch', (tester) async {
    final fixture = await _start(tester);
    await fixture.container
        .read(replyVersionsProvider.notifier)
        .recordFork(HostRef.local, parentSessionId: 's1', parentPromptSeq: 1, childSessionId: 's2', childPromptSeq: 2);
    await fixture.container.read(drawerViewProvider.notifier).setGroupVersions(false);
    await _settle(tester);
    expect(_tile('A second'), findsOneWidget);
    await _singleConfirmation(tester);
    expect(find.byKey(includeVersions), findsNothing);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.backend.calls.map((call) => call.id), ['s1']);
    expect(_tile('A second'), findsOneWidget);
  });

  testWidgets('deleting a folded row explains that other versions remain', (tester) async {
    final fixture = await _start(tester);
    await fixture.container
        .read(replyVersionsProvider.notifier)
        .recordFork(HostRef.local, parentSessionId: 's1', parentPromptSeq: 1, childSessionId: 's2', childPromptSeq: 2);
    await _settle(tester);
    expect(_tile('A second'), findsNothing);
    await _singleConfirmation(tester);
    expect(find.textContaining('只删除所选版本'), findsOneWidget);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.backend.calls.map((call) => call.id), ['s1']);
    expect(_tile('A second'), findsOneWidget);
  });

  testWidgets('confirmed single deletion removes only acknowledged row, never archives', (tester) async {
    final fixture = await _start(tester);
    await _singleConfirmation(tester);
    expect(fixture.backend.calls, isEmpty);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.backend.calls.map((call) => call.id), ['s1']);
    expect(_tile('A first'), findsNothing);
    expect(_tile('A second'), findsOneWidget);
    expect(fixture.container.read(currentSessionProvider), isNull);
    expect(fixture.host.argsOf('workspace/archiveSession'), isEmpty);
    expect(find.text('已永久删除 1 个对话'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('deletion receipt leaves the real composer visible and tappable after closing the drawer', (
    tester,
  ) async {
    await _start(tester, showChat: true);
    await _singleConfirmation(tester);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(find.text('已永久删除 1 个对话'), findsOneWidget);

    // The drawer's scrim closes it while the receipt is still on screen.
    final size = tester.view.physicalSize / tester.view.devicePixelRatio;
    await tester.tapAt(Offset(size.width - 20, size.height / 2));
    await _settle(tester);
    final input = find.descendant(of: find.byType(Composer), matching: find.byType(EditableText));
    expect(input, findsOneWidget);
    final receipt = find.text('已永久删除 1 个对话');
    final receiptCard = find.ancestor(of: receipt, matching: find.byType(Material)).first;
    expect(tester.getRect(receiptCard).bottom, lessThan(tester.getRect(input).top));
    await tester.tap(input);
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.widget<EditableText>(input).focusNode.hasFocus, isTrue);
    await tester.enterText(input, '继续输入');
    expect(tester.widget<EditableText>(input).controller.text, '继续输入');

    tester.view.viewInsets = FakeViewPadding(bottom: 300 * tester.view.devicePixelRatio);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('已永久删除 1 个对话'), findsOneWidget);
    expect(tester.getRect(receiptCard).bottom, lessThan(tester.getRect(input).top));
    expect(tester.widget<EditableText>(input).focusNode.hasFocus, isTrue);
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(MaterialBanner), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final timeout in [false, true]) {
    testWidgets('deletion receipt fades with the banner on entry and exit (timeout: $timeout)', (tester) async {
      await _start(tester, animations: true);
      await _singleConfirmation(tester);
      await tester.tap(_confirm);
      final banner = find.byType(MaterialBanner);
      for (var i = 0; i < 30 && banner.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      final fade = find.descendant(of: banner, matching: find.byType(FadeTransition)).first;
      double opacity() => tester.widget<FadeTransition>(fade).opacity.value;
      await tester.pump(const Duration(milliseconds: 80));
      expect(opacity(), allOf(greaterThan(0), lessThan(1)));
      final entering = tester.getSize(banner).height;
      await tester.pump(const Duration(milliseconds: 250));
      expect(opacity(), 1);
      final height = tester.getSize(banner).height;
      expect(entering, lessThan(height));
      if (timeout) {
        await tester.pump(const Duration(milliseconds: 3680));
      } else {
        await tester.tap(find.descendant(of: banner, matching: find.text('关闭')));
        await tester.pump();
      }
      await tester.pump(const Duration(milliseconds: 80));
      expect(opacity(), allOf(greaterThan(0), lessThan(1)));
      expect(tester.getSize(banner).height, lessThan(height));
      await tester.pump(const Duration(milliseconds: 260));
      expect(banner, findsNothing);
    });
  }

  testWidgets('deletion receipt can be dismissed without dismissing the conversation', (tester) async {
    await _start(tester);
    await _singleConfirmation(tester);
    await tester.tap(_confirm);
    await _settle(tester);
    await tester.tap(find.descendant(of: find.byType(MaterialBanner), matching: find.text('关闭')));
    await _settle(tester);
    expect(find.byType(MaterialBanner), findsNothing);
    expect(find.byType(HomeShell), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a retired deletion receipt cannot dismiss the next banner', (tester) async {
    await _start(tester);
    await _singleConfirmation(tester);
    await tester.tap(_confirm);
    await _settle(tester);
    final messenger = ScaffoldMessenger.of(tester.element(find.byType(HomeShell)));
    messenger.removeCurrentMaterialBanner();
    messenger.showMaterialBanner(
      MaterialBanner(
        content: const Text('Another notice'),
        actions: [TextButton(onPressed: () {}, child: const Text('OK'))],
      ),
    );
    await _settle(tester);
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('Another notice'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('unsupported host explains disabled delete without archive fallback', (tester) async {
    final fixture = await _start(tester, backend: _DeletionBackend()..available = false);
    await tester.longPress(_tile('A first'));
    await _settle(tester);
    await tester.ensureVisible(_deleteAction);
    expect(_deleteTile(tester).onTap, isNull);
    expect(find.text('这台主机不支持永久删除，可以归档'), findsOneWidget);
    expect(find.text('归档'), findsOneWidget);
    expect(fixture.backend.calls, isEmpty);
    expect(fixture.host.argsOf('workspace/archiveSession'), isEmpty);
  });

  testWidgets('capability probe errors show unavailable and never archive instead', (tester) async {
    final backend = _DeletionBackend()..supportError = const DshClosedException('controlled fake failure');
    final fixture = await _start(tester, backend: backend);
    await tester.longPress(_tile('A first'));
    await _settle(tester);
    await tester.ensureVisible(_deleteAction);
    expect(_deleteTile(tester).onTap, isNull);
    expect(find.text('暂时无法删除，请重连或更新主机'), findsOneWidget);
    expect(backend.calls, isEmpty);
    expect(fixture.host.argsOf('workspace/archiveSession'), isEmpty);
  });

  testWidgets('capability loading disables deletion until safe support is confirmed', (tester) async {
    final gate = Completer<bool>();
    final fixture = await _start(tester, backend: _DeletionBackend()..supportReply = gate);
    await tester.longPress(_tile('A first'));
    await _settle(tester);
    await tester.ensureVisible(_deleteAction);
    expect(_deleteTile(tester).onTap, isNull);
    expect(find.text('正在检查此主机是否支持永久删除…'), findsOneWidget);
    gate.complete(true);
    await _settle(tester);
    expect(_deleteTile(tester).onTap, isNotNull);
    expect(fixture.backend.calls, isEmpty);
  });

  testWidgets('capability states map to three different explanations, never a false refusal', (tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      goldenApp(
        brightness: Brightness.light,
        home: Builder(
          builder: (inner) {
            context = inner;
            return const SizedBox.expand();
          },
        ),
      ),
    );
    String? reason(SessionDeletionSupport support, {List<String> ids = const ['s1']}) => sessionDeletionDisabledReason(
      context,
      available: AsyncData(support),
      busy: false,
      sessions: const [],
      ids: ids,
    );
    // Not asked yet (no live connection / no ready mux generation) is a
    // "temporarily unavailable", never "this host does not support it".
    expect(reason(SessionDeletionSupport.unknown), '暂时无法删除，请重连或更新主机');
    expect(reason(SessionDeletionSupport.unsupported), '这台主机不支持永久删除，可以归档');
    expect(reason(SessionDeletionSupport.supported, ids: const []), isNull);
  });

  testWidgets('running single and mixed bulk selection cannot request deletion', (tester) async {
    final fixture = await _start(tester);
    await tester.longPress(_tile('A running'));
    await _settle(tester);
    await tester.ensureVisible(_deleteAction);
    expect(_deleteTile(tester).onTap, isNull);
    expect(find.textContaining('请先停止运行中的任务'), findsOneWidget);
    await tester.tapAt(const Offset(380, 100));
    await _settle(tester);
    fixture.container.read(drawerSelectionProvider.notifier).start('s1');
    fixture.container.read(drawerSelectionProvider.notifier).toggle('running');
    await _settle(tester);
    final label = find.descendant(of: find.byType(SelectionActionBar), matching: find.text('删除'));
    final ink = find.ancestor(of: label, matching: find.byType(InkWell)).first;
    expect(tester.widget<InkWell>(ink).onTap, isNull);
    expect(fixture.backend.calls, isEmpty);
  });

  testWidgets('bulk count confirmation reports exact partial failures and keeps failed rows', (tester) async {
    final backend = _DeletionBackend()..failures['s2'] = 'writer-held';
    final fixture = await _start(tester, backend: backend);
    await _bulkConfirmation(tester, fixture.container);
    expect(find.text('永久删除 2 个对话？'), findsOneWidget);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(backend.calls.map((call) => call.id), ['s1', 's2']);
    expect(_tile('A first'), findsNothing);
    expect(_tile('A second'), findsOneWidget);
    expect(fixture.container.read(drawerSelectionProvider), {'s2'});
    expect(find.text('已删除 1 个，失败 1 个'), findsOneWidget);
    expect(_failure('s2', 'A second'), findsOneWidget);
    expect(_failure('s2', 's2 (writer-held)'), findsOneWidget);
    expect(fixture.host.argsOf('workspace/archiveSession'), isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('host storage failures keep the selection and distinguish capacity from permissions', (tester) async {
    final backend = _DeletionBackend()
      ..failures['s1'] = 'storage-full'
      ..failures['s2'] = 'storage-denied';
    final fixture = await _start(tester, backend: backend);
    await _bulkConfirmation(tester, fixture.container);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.container.read(drawerSelectionProvider), {'s1', 's2'});
    expect(find.textContaining('主机存储空间不足'), findsOneWidget);
    expect(find.textContaining('主机存储只读或权限不足'), findsOneWidget);
    expect(find.textContaining('controlled fake rejection'), findsNothing);
    expect(backend.calls, hasLength(2));
  });

  testWidgets('blocked rows distinguish a schedule from a subagent and retain the host code', (tester) async {
    final backend = _DeletionBackend()
      ..failures['s1'] = 'session-related'
      ..failures['s2'] = 'session-related'
      ..blockers['s1'] = 'schedule'
      ..blockers['s2'] = 'subagent';
    final fixture = await _start(tester, backend: backend);
    await _bulkConfirmation(tester, fixture.container);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(_failure('s1', 'A first'), findsOneWidget);
    expect(_failure('s1', '请先移除关联的定时任务'), findsOneWidget);
    expect(_failure('s2', 'A second'), findsOneWidget);
    expect(_failure('s2', '这是子代理对话'), findsOneWidget);
    expect(find.textContaining('(session-related)'), findsNWidgets(2));
    expect(fixture.container.read(drawerSelectionProvider), {'s1', 's2'});
    expect(tester.takeException(), isNull);
  });

  testWidgets('all failures retain rows and report each exact stable reason', (tester) async {
    final backend = _DeletionBackend()
      ..failures['s1'] = 'session-active'
      ..failures['s2'] = 'session-related';
    final fixture = await _start(tester, backend: backend);
    await _bulkConfirmation(tester, fixture.container);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(_tile('A first'), findsOneWidget);
    expect(_tile('A second'), findsOneWidget);
    expect(fixture.container.read(drawerSelectionProvider), {'s1', 's2'});
    expect(find.text('已删除 0 个，失败 2 个'), findsOneWidget);
    expect(_failure('s1', 'A first'), findsOneWidget);
    expect(_failure('s1', 's1 (session-active)'), findsOneWidget);
    expect(_failure('s2', 'A second'), findsOneWidget);
    expect(_failure('s2', 's2 (session-related)'), findsOneWidget);
    expect(find.textContaining('请先处理关联的定时任务'), findsOneWidget);
    expect(find.textContaining('主对话'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('unconfirmed deletion stops batch and marks remaining IDs not attempted', (tester) async {
    final backend = _DeletionBackend()..failures['s1'] = 'connection-lost';
    final fixture = await _start(tester, backend: backend);
    await _bulkConfirmation(tester, fixture.container);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(backend.calls.map((call) => call.id), ['s1']);
    expect(_tile('A first'), findsOneWidget);
    expect(_tile('A second'), findsOneWidget);
    expect(find.textContaining('(connection-lost)'), findsOneWidget);
    expect(find.textContaining('(not-attempted)'), findsOneWidget);
    expect(find.textContaining('连接断了，请刷新列表确认是否已删除。'), findsOneWidget);
    expect(fixture.container.read(drawerSelectionProvider), {'s1', 's2'});
    expect(tester.takeException(), isNull);
  });

  testWidgets('a replacement selection cannot inherit an old bulk confirmation', (tester) async {
    final fixture = await _start(tester);
    await _bulkConfirmation(tester, fixture.container);
    fixture.container.read(drawerSelectionProvider.notifier).start('s1');
    fixture.container.read(drawerSelectionProvider.notifier).toggle('s2');
    final newer = fixture.container.read(drawerSelectionProvider);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(fixture.backend.calls, isEmpty);
    expect(fixture.container.read(drawerSelectionProvider), same(newer));
    expect(tester.takeException(), isNull);
  });

  testWidgets('held batch shows progress and leaves rows until acknowledgement', (tester) async {
    final gate = Completer<void>();
    addTearDown(() {
      if (!gate.isCompleted) gate.complete();
    });
    final backend = _DeletionBackend()..firstDeleteReply = gate;
    final fixture = await _start(tester, backend: backend);
    await _bulkConfirmation(tester, fixture.container);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(find.byKey(const ValueKey('session-delete-progress')), findsOneWidget);
    expect(fixture.container.read(sessionDeletionBusyProvider), isTrue);
    expect(_tile('A first'), findsOneWidget);
    expect(backend.calls, hasLength(1));
    gate.complete();
    await _settle(tester);
    expect(find.byKey(const ValueKey('session-delete-progress')), findsNothing);
    expect(fixture.container.read(drawerSelectionProvider), isNull);
    expect(find.text('已永久删除 2 个对话'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final stage in ['action sheet', 'confirmation']) {
    testWidgets('A to B to A permanently retires old $stage consent', (tester) async {
      final fixture = await _start(tester);
      await tester.longPress(_tile('A first'));
      await _settle(tester);
      await tester.ensureVisible(_deleteAction);
      if (stage == 'confirmation') {
        await tester.tap(_deleteAction);
        await _settle(tester);
      }
      await _switchToB(tester, fixture.container, fixture.backend);
      fixture.container.read(switchConnectionProvider.notifier).set(fixture.connection);
      fixture.container.read(activeHostProvider.notifier).select(HostRef.local);
      await _settle(tester);
      if (stage == 'confirmation') {
        expect(tester.widget<FilledButton>(_confirm).onPressed, isNull);
      } else {
        expect(_deleteTile(tester).onTap, isNull);
      }
      expect(find.text('主机或连接变了，请取消后重新操作'), findsOneWidget);
      expect(fixture.backend.calls, isEmpty);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a same-client mux reconnect keeps the open confirmation valid', (tester) async {
    final fixture = await _start(tester);
    await _singleConfirmation(tester);
    final ready = fixture.connection.client.mux.lastReadyGenerationNumber;
    fixture.connection.client.mux.reconnect();
    await _settle(tester);
    expect(fixture.connection.client.mux.lastReadyGenerationNumber, greaterThan(ready));
    // Deleting is one HTTP request, not an event-stream operation: the same
    // client reconnected to the same host is still the same authority, so the
    // confirmation is not thrown away (nor shown as "the host changed").
    expect(find.text('主机或连接变了，请取消后重新操作'), findsNothing);
    await _settle(tester);
    expect(tester.widget<FilledButton>(_confirm).onPressed, isNotNull);
    expect(fixture.backend.calls, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('host switch while delete is held stops remaining batch and suppresses late UI', (tester) async {
    final gate = Completer<void>();
    addTearDown(() {
      if (!gate.isCompleted) gate.complete();
    });
    final backend = _DeletionBackend()..firstDeleteReply = gate;
    final fixture = await _start(tester, backend: backend);
    await _bulkConfirmation(tester, fixture.container);
    await tester.tap(_confirm);
    await _settle(tester);
    expect(backend.calls, hasLength(1));
    final b = await _switchToB(tester, fixture.container, backend);
    fixture.container.read(drawerSelectionProvider.notifier).start('s1');
    final newer = fixture.container.read(drawerSelectionProvider);
    gate.complete();
    await _settle(tester);
    expect(backend.calls, hasLength(1));
    expect(backend.calls.where((call) => identical(call.client, b.client)), isEmpty);
    expect(fixture.container.read(drawerSelectionProvider), same(newer));
    expect(_tile('B first'), findsOneWidget);
    expect(find.byKey(const ValueKey('session-delete-failures')), findsNothing);
    expect(find.text('已永久删除 2 个对话'), findsNothing);
    expect(find.byKey(const ValueKey('session-delete-progress')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
