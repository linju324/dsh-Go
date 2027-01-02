import 'dart:io';

import 'package:dsh_app/state/agent_avatar_state.dart';
import 'package:dsh_app/state/hive_state.dart';
import 'package:dsh_app/ui/chat/agent/agent_empty_state.dart';
import 'package:dsh_app/ui/chat/agent/agent_mark.dart';
import 'package:dsh_app/ui/hive/hive_bits.dart';
import 'package:dsh_app/ui/hive/hive_map_parts.dart';
import 'package:dsh_app/ui/hive/hive_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';

import '../chat/support/harness.dart' show testApp;
import '../desktop/support.dart' show desktopOverrides;
import '../shell/golden_harness.dart' show goldenApp;

const id = 'acp:custom-hermes';

Uint8List _picture() {
  final image = img.Image(width: 400, height: 200);
  img.fillRect(image, x1: 100, y1: 0, x2: 299, y2: 199, color: img.ColorRgb8(255, 0, 0));
  return img.encodePng(image);
}

class _Avatar extends CustomAgentAvatar {
  _Avatar(super.id);

  int loads = 0;

  @override
  Future<Uint8List?> build() async {
    loads++;
    return null;
  }

  @override
  Future<void> replace(Uint8List? source) async => state = AsyncData(source);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('MiniMax Code has a bundled mark and keeps its custom preset fallback', () async {
    final mark = agentMarkOf('acp:minimax');
    expect(mark, (asset: 'assets/agents/minimax.png', mono: false));
    expect(agentMarkOf('acp:custom-old', label: 'MiniMax Code'), mark);
    expect((await rootBundle.load(mark!.asset)).lengthInBytes, isPositive);
  });

  test('a Grok custom agent gets the bundled mono mark', () async {
    final mark = agentMarkOf('acp:custom-grok', label: 'Grok');
    expect(mark, (asset: 'assets/agents/grok.png', mono: true));
    expect((await rootBundle.load(mark!.asset)).lengthInBytes, isPositive);
  });

  test('a custom avatar survives a restart, with a square crop and no source path in its filename', () async {
    final directory = await Directory.systemTemp.createTemp('agent_avatar_');
    addTearDown(() => directory.delete(recursive: true));
    ProviderContainer open() =>
        ProviderContainer.test(overrides: [agentAvatarDirectoryProvider.overrideWithValue(Future.value(directory))]);
    final app = open();
    final key = agentAvatarProvider('acp:custom-profile/with:path');
    final avatar = app.read(key.notifier);
    await avatar.replace(_picture());
    final png = app.read(key).requireValue!;
    final thumbnail = img.decodePng(png)!;
    expect((thumbnail.width, thumbnail.height), (192, 192));
    expect(thumbnail.getPixel(5, 5).r, greaterThan(240)); // Cropped, not stretched.
    expect(directory.listSync().single.path, isNot(contains('profile')));
    await expectLater(avatar.replace(Uint8List.fromList([1, 2, 3])), throwsA(anything));
    expect(app.read(key).value, same(png));

    final reopened = open();
    expect(await reopened.read(key.future), orderedEquals(png));
    expect(await reopened.read(agentAvatarProvider(id).future), isNull);
    await reopened.read(key.notifier).replace(null);
    expect(await open().read(key.future), isNull);
    expect(directory.listSync(), isEmpty);
  });

  testWidgets('agent list, switcher, Hive seat and map share an avatar across seat names', (tester) async {
    final avatar = _Avatar(id);
    final motion = HiveMotion();
    addTearDown(motion.dispose);
    const cell = HiveCell(id: 'slot', device: 0, agent: id, name: 'Helper');
    await tester.pumpWidget(
      goldenApp(
        brightness: Brightness.light,
        overrides: [agentAvatarProvider(id).overrideWith(() => avatar)],
        home: Scaffold(
          body: Row(
            children: [
              const AgentMark(id: id, label: 'omp'),
              const AgentGlyph(id: id, label: 'omp'),
              const HiveMark(id, name: 'Reviewer'),
              SizedBox.square(
                dimension: 64,
                child: HiveCellMark(cell: cell, radius: 28, motion: motion, label: 'Helper', onTap: () {}),
              ),
              const AgentMark(id: 'codex', label: 'Codex'),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('OM'), findsNWidgets(2));
    expect(find.text('RE'), findsOneWidget);
    expect(find.text('HE'), findsOneWidget);
    expect(avatar.loads, 1);
    final image = _picture();
    await avatar.replace(image);
    await tester.pumpAndSettle();
    final images = tester.widgetList<Image>(find.byType(Image)).map((w) => w.image);
    expect(images.whereType<MemoryImage>().map((m) => m.bytes), [image, image, image, image]);
    expect(images.whereType<AssetImage>().single.assetName, 'assets/agents/codex.png');
    await avatar.replace(null);
    await tester.pumpAndSettle();
    expect(find.text('OM'), findsNWidgets(2));
    expect(avatar.loads, 1);
  });

  testWidgets('the custom Goose welcome mark can override and restore its bundled icon', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final avatar = _Avatar(id);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...desktopOverrides(session: null, panelOpen: false),
          agentAvatarProvider(id).overrideWith(() => avatar),
        ],
        child: testApp(
          Scaffold(
            body: AgentEmptyState(backendId: id, label: 'Goose', opening: false, onSuggestion: (_) {}),
          ),
        ),
      ),
    );
    await tester.pump();
    final goose = find.image(const AssetImage('assets/agents/goose.png'));
    expect(goose, findsWidgets);
    final image = _picture();
    await avatar.replace(image);
    await tester.pump();
    expect(find.image(MemoryImage(image)), findsOneWidget);
    expect(goose, findsNothing);
    await avatar.replace(null);
    await tester.pump();
    expect(goose, findsWidgets);
  });
}
