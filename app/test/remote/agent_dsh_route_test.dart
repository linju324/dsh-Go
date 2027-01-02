import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_app/state/agent_known_state.dart';
import 'package:dsh_app/state/agent_live_state.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_app/ui/remote/agent_engine_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../chat/support/harness.dart';

const _a = HostRef.relay('A');
const _b = HostRef.relay('B');

class _Host extends ActiveHostController {
  @override
  HostRef build() => _a;
  @override
  void select(HostRef host) => state = host;
}

class _Known extends KnownAgents {
  @override
  List<KnownAgent> build() => const [
    KnownAgent(id: 'dsh', label: 'DSH'),
    KnownAgent(id: 'acp:antigravity', label: 'Antigravity'),
  ];
}

HostConnection _connection({bool native = true, HostRef host = _a}) =>
    HostConnection(client: fakeConnection.client, isLocal: false, hostId: host.id, kind: host.kind, hasDsh: native);

void main() {
  setUpAll(loadTestFonts);
  tearDown(AgentBackendChoiceController.resetPreload);
  final key = AgentBackendChoiceController.keyFor(_a);

  for (final (choice, native, expected) in [
    ('dsh', true, null),
    ('dsh', false, 'dsh'),
    ('acp:dsh', true, 'acp:dsh'),
    ('acp:dsh', false, 'acp:dsh'),
  ]) {
    test('a restored $choice routes according to Remote capabilities (native: $native)', () async {
      SharedPreferences.setMockInitialValues({key: choice});
      await AgentBackendChoiceController.preload(defaultHost: _a);
      final c = ProviderContainer.test(
        overrides: [
          activeHostProvider.overrideWith(_Host.new),
          activeConnectionProvider.overrideWithValue(AsyncData(_connection(native: native))),
        ],
      );
      expect(c.read(activeAgentBackendProvider), expected);
      expect((await SharedPreferences.getInstance()).getString(key), choice);
    });
  }

  test('an empty fresh scan wins over a stale saved engine list during startup', () async {
    const stored = 'agent_known.relay.A';
    SharedPreferences.setMockInitialValues({stored: '[{"id":"old","label":"Old"}]'});
    final c = ProviderContainer.test(overrides: [activeHostProvider.overrideWith(_Host.new)]);
    c.read(knownAgentsProvider.notifier).keep(const []);
    await Future<void>.delayed(Duration.zero);
    expect(c.read(knownAgentsProvider), isEmpty);
    expect((await SharedPreferences.getInstance()).getString(stored), '[]');
  });

  test('resolving a desktop DSH choice does not open an engine', () async {
    const desktop = HostRef.thisComputer;
    SharedPreferences.setMockInitialValues({AgentBackendChoiceController.keyFor(desktop): 'dsh'});
    await AgentBackendChoiceController.preload(defaultHost: desktop);
    final c = ProviderContainer.test(
      overrides: [
        activeHostProvider.overrideWith(_Host.new),
        activeConnectionProvider.overrideWith((ref) => fail('desktop engine must stay cold')),
        agentBackendsConnectionProvider.overrideWith((ref) => fail('desktop agents must stay cold')),
      ],
    );
    c.read(activeHostProvider.notifier).select(desktop);
    expect(c.read(agentEngineChoiceProvider), 'dsh');
  });

  test('a confirmed native connection resolves the alias without rewriting an agents-only choice', () async {
    SharedPreferences.setMockInitialValues({key: 'dsh'});
    HostConnection? current;
    final c = ProviderContainer.test(
      overrides: [
        activeHostProvider.overrideWith(_Host.new),
        activeConnectionProvider.overrideWith((ref) => AsyncData(current)),
      ],
    );
    c.read(agentBackendChoiceProvider);
    await Future<void>.delayed(Duration.zero);
    expect(c.read(activeAgentBackendProvider), 'dsh');
    current = _connection();
    c.invalidate(activeConnectionProvider);
    expect(c.read(activeAgentBackendProvider), isNull);
    current = _connection(native: false);
    c.invalidate(activeConnectionProvider);
    expect(c.read(activeAgentBackendProvider), 'dsh');
  });

  test('a late native connection cannot overwrite a newer manual choice', () async {
    SharedPreferences.setMockInitialValues({key: 'dsh'});
    HostConnection? current = _connection(host: _b);
    final c = ProviderContainer.test(
      overrides: [
        activeHostProvider.overrideWith(_Host.new),
        activeConnectionProvider.overrideWith((ref) => AsyncData(current)),
      ],
    );
    c.read(agentBackendChoiceProvider);
    await Future<void>.delayed(Duration.zero);
    expect(c.read(activeAgentBackendProvider), 'dsh');
    current = null;
    c.invalidate(activeConnectionProvider);
    expect(c.read(activeAgentBackendProvider), 'dsh');
    await c.read(agentBackendChoiceProvider.notifier).select('codex');
    current = _connection();
    c.invalidate(activeConnectionProvider);
    expect(c.read(activeAgentBackendProvider), 'codex');
    expect((await SharedPreferences.getInstance()).getString(key), 'codex');
  });

  testWidgets('the single DSH capsule is selected for a restored native Remote alias', (t) async {
    SharedPreferences.setMockInitialValues({key: 'dsh'});
    await t.pumpWidget(
      testApp(
        Scaffold(body: AgentEngineBar(onLeave: () {})),
        overrides: [
          activeHostProvider.overrideWith(_Host.new),
          activeConnectionProvider.overrideWithValue(AsyncData(_connection())),
          knownAgentsProvider.overrideWith(_Known.new),
          agentLiveProvider.overrideWith((ref) async => const []),
          agentBackendsProvider.overrideWith((ref) async => null),
        ],
      ),
    );
    await pumpFrames(t);
    expect(find.text('DSH'), findsOneWidget);
    expect(find.text('Antigravity'), findsNothing);
    final capsule = find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'DSH');
    final antigravity = find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'Antigravity');
    expect(capsule, findsOneWidget);
    expect(antigravity, findsOneWidget);
    expect(t.widget<Semantics>(capsule).properties.selected, isTrue);
    await t.tap(antigravity);
    await pumpFrames(t);
    final c = ProviderScope.containerOf(t.element(find.byType(AgentEngineBar)));
    expect(c.read(activeAgentBackendProvider), 'acp:antigravity');
  });

  test('leaving a host while clearing its startup override keeps the next host’s last-used agent', () async {
    final other = AgentBackendChoiceController.keyFor(_b);
    final startup = StartupAgentController.keyFor(_a);
    SharedPreferences.setMockInitialValues({key: 'codex', startup: 'codex', other: 'claude'});
    final c = ProviderContainer.test(overrides: [activeHostProvider.overrideWith(_Host.new)]);
    c.read(startupAgentProvider);
    c.read(agentBackendChoiceProvider);
    await Future<void>.delayed(Duration.zero);
    final saving = c.read(startupAgentProvider.notifier).set(null);
    c.read(activeHostProvider.notifier).select(_b);
    await saving;
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(startup), isNull);
    expect(prefs.getString(other), 'claude');
    c.read(agentBackendChoiceProvider);
    await Future<void>.delayed(Duration.zero);
    expect(c.read(agentBackendChoiceProvider), 'claude');
  });
}
