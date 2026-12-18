// Hundreds of tool calls: expanding a finished turn must stay lazy and
// interactive. Timings here are widget-test wall time, not phone frames.

import 'package:dsh_app/state/chat_state.dart';
import 'package:dsh_app/ui/chat/chat_list.dart';
import 'package:dsh_app/ui/chat/widgets/lazy_expand.dart';
import 'package:dsh_app/ui/chat/widgets/tool_row.dart';
import 'package:dsh_app/ui/chat/widgets/turn_process.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/harness.dart';
import 'support/sample_chat.dart';

final _time = DateTime(2026, 10, 23);

ChatState _finishedTurn({required int tools, required bool grouped}) {
  return ChatState(
    loading: false,
    running: false,
    items: [
      user(1, '开始一次很长的工具回合'),
      for (var i = 0; i < tools; i++) ...[
        if (!grouped) assistant(i * 3 + 2, '', reasoning: '思考 $i：先看当前结果，再决定下一步命令。'),
        tool(
          't$i',
          'bash',
          {'command': 'echo stress-$i && printf "line %s\\n" {1..12}'},
          result: List.generate(12, (n) => 'stress-$i line $n').join('\n'),
        ),
      ],
      assistant(tools * 3 + 4, '最终回答', rowKey: 'final'),
    ],
    turns: [
      TurnTrace(
        turn: 1,
        startSeq: 1,
        start: _time,
        spans: const [],
        endSeq: tools * 3 + 5,
        end: _time.add(const Duration(seconds: 40)),
        endReason: const TurnEndReason('completed'),
      ),
    ],
  );
}

Future<void> _mount(WidgetTester tester, ChatState state) async {
  usePhoneView(tester);
  final harness = ChatHarness(session: 's1', states: {'s1': state});
  await tester.pumpWidget(
    testApp(
      const Scaffold(body: ChatList(sessionId: 's1', topInset: 0, bottomInset: 0)),
      overrides: harness.overrides,
    ),
  );
  await pumpFrames(tester, 6);
}

void main() {
  setUpAll(loadTestFonts);

  testWidgets('300 interleaved tool calls expand without building every row', (tester) async {
    await _mount(tester, _finishedTurn(tools: 300, grouped: false));
    expect(find.byType(TurnProcess), findsOneWidget);
    expect(find.textContaining('300 次工具调用'), findsOneWidget);
    expect(find.byType(ToolRow), findsNothing);

    final expand = Stopwatch()..start();
    await tester.tap(find.textContaining('已完成'));
    await tester.pump();
    expand.stop();
    final built = find.byType(ToolRow).evaluate().length;
    debugPrint('[STRESS] interleaved 300 expand=${expand.elapsedMilliseconds}ms toolRows=$built');

    expect(tester.takeException(), isNull);
    expect(find.byType(LazyExpandList), findsOneWidget);
    expect(built, greaterThan(0));
    expect(built, lessThan(40));
    expect(expand.elapsedMilliseconds, lessThan(800));

    final scroll = Stopwatch()..start();
    var maxPump = 0;
    for (var i = 0; i < 12; i++) {
      final frame = Stopwatch()..start();
      await tester.drag(
        find.descendant(of: find.byType(LazyExpandList), matching: find.byType(Scrollable)),
        const Offset(0, -280),
      );
      await tester.pump();
      frame.stop();
      if (frame.elapsedMilliseconds > maxPump) maxPump = frame.elapsedMilliseconds;
    }
    scroll.stop();
    debugPrint('[STRESS] interleaved scroll=${scroll.elapsedMilliseconds}ms maxPump=${maxPump}ms toolRows=${find.byType(ToolRow).evaluate().length}');
    expect(tester.takeException(), isNull);
    expect(maxPump, lessThan(400));

    final visible = find.byType(ToolRow);
    expect(visible, findsWidgets);
    await tester.tap(visible.first);
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('300 consecutive tool calls open the group lazily', (tester) async {
    await _mount(tester, _finishedTurn(tools: 300, grouped: true));
    expect(find.byType(TurnProcess), findsOneWidget);

    await tester.tap(find.textContaining('已完成'));
    await tester.pump();
    expect(find.byType(LazyExpandList), findsOneWidget);
    expect(find.byType(ToolGroup), findsWidgets);

    final groupExpand = Stopwatch()..start();
    await tester.tap(find.byType(ToolGroup).first);
    await tester.pump();
    groupExpand.stop();
    final built = find.byType(ToolRow).evaluate().length;
    debugPrint('[STRESS] grouped 300 expand=${groupExpand.elapsedMilliseconds}ms toolRows=$built');
    expect(tester.takeException(), isNull);
    expect(built, greaterThan(0));
    expect(built, lessThan(40));
    expect(groupExpand.elapsedMilliseconds, lessThan(800));

    await tester.scrollUntilVisible(
      find.textContaining('stress-299'),
      320,
      scrollable: find.descendant(of: find.byType(LazyExpandList), matching: find.byType(Scrollable)).last,
    );
    expect(find.textContaining('stress-299'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
