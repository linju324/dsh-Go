// Large turn-process / tool-group expands must not build every child row
// in the first frame; a long diff must clip and offer the full page.

import 'package:dsh_app/ui/chat/chat_rows.dart';
import 'package:dsh_app/ui/chat/output_page.dart';
import 'package:dsh_app/ui/chat/render/diff_view.dart';
import 'package:dsh_app/ui/chat/widgets/lazy_expand.dart';
import 'package:dsh_app/ui/chat/widgets/tool_row.dart';
import 'package:dsh_app/ui/chat/widgets/turn_process.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/harness.dart';
import 'support/sample_chat.dart';

final _t0 = DateTime(2026, 10, 23, 14, 30);

TurnProcessRow _process(int count) => TurnProcessRow(
  TurnTrace(
    turn: 1,
    startSeq: 1,
    start: _t0,
    spans: const [],
    endSeq: count + 2,
    end: _t0.add(const Duration(seconds: 8)),
    endReason: const TurnEndReason('completed'),
  ),
  [
    for (var i = 0; i < count; i++) ToolCallRow(tool('t$i', 'bash', {'command': 'echo $i'}, result: '$i')),
  ],
  toolCalls: count,
  messages: 0,
);

void main() {
  setUpAll(loadTestFonts);

  testWidgets('a 27-tool turn like the freeze report builds only visible rows', (tester) async {
    usePhoneView(tester);
    final built = <String>{};
    final rows = <ChatRow>[
      for (var i = 0; i < 27; i++) ...[
        AssistantRow(assistant(i * 2, '', reasoning: '思考 $i')),
        ToolCallRow(tool('t$i', 'bash', {'command': 'echo $i'}, result: '$i')),
      ],
    ];
    final row = TurnProcessRow(
      TurnTrace(
        turn: 1,
        startSeq: 1,
        start: _t0,
        spans: const [],
        endSeq: 80,
        end: _t0.add(const Duration(seconds: 8)),
        endReason: const TurnEndReason('completed'),
      ),
      rows,
      toolCalls: 27,
      messages: 0,
    );
    await tester.pumpWidget(
      testApp(
        Scaffold(
          body: TurnProcess(
            row: row,
            gapBefore: (_, _) => 0,
            buildRow: (child) {
              built.add(child.key);
              return SizedBox(height: 36, child: Text(child.key));
            },
          ),
        ),
      ),
    );
    await tester.tap(find.textContaining('已完成'));
    await tester.pump();
    expect(find.byType(LazyExpandList), findsOneWidget);
    expect(find.descendant(of: find.byType(TurnProcess), matching: find.byType(SizeTransition)), findsNothing);
    expect(built.length, lessThan(rows.length));
  });

  testWidgets('a large turn process builds only the visible rows until scrolled', (tester) async {
    usePhoneView(tester);
    final built = <String>{};
    final row = _process(60);
    await tester.pumpWidget(
      testApp(
        Scaffold(
          body: TurnProcess(
            row: row,
            gapBefore: (_, _) => 0,
            buildRow: (child) {
              built.add(child.key);
              return SizedBox(height: 36, child: Text(child.key));
            },
          ),
        ),
      ),
    );
    expect(built, isEmpty);
    await tester.tap(find.textContaining('已完成'));
    await tester.pump();
    expect(find.byType(LazyExpandList), findsOneWidget);
    expect(find.byType(SizeTransition), findsNothing);
    expect(built.length, lessThan(40));
    expect(find.text(row.rows.last.key), findsNothing);

    await tester.scrollUntilVisible(
      find.text(row.rows.last.key),
      240,
      scrollable: find.descendant(of: find.byType(LazyExpandList), matching: find.byType(Scrollable)),
    );
    expect(find.text(row.rows.last.key), findsOneWidget);
  });

  testWidgets('a large tool group builds a lazy list instead of every ToolRow', (tester) async {
    usePhoneView(tester);
    final tools = [
      for (var i = 0; i < 24; i++) tool('g$i', 'bash', {'command': 'echo group-$i'}, result: 'ok'),
    ];
    await tester.pumpWidget(
      testApp(
        Scaffold(
          body: ToolGroup(tools: tools, onRespond: (_, _) async {}),
        ),
      ),
    );
    expect(find.byType(ToolRow), findsNothing);
    await tester.tap(find.byType(ToolGroup));
    await tester.pump();
    expect(find.byType(LazyExpandList), findsOneWidget);
    expect(find.byType(ToolRow).evaluate().length, lessThan(20));
    expect(find.textContaining('echo group-23'), findsNothing);

    await tester.scrollUntilVisible(
      find.textContaining('echo group-23'),
      240,
      scrollable: find.descendant(of: find.byType(LazyExpandList), matching: find.byType(Scrollable)),
    );
    expect(find.textContaining('echo group-23'), findsOneWidget);
  });

  testWidgets('a long diff clips inline and opens the full page', (tester) async {
    usePhoneView(tester);
    final diff = ['@@ -1 +1 @@', for (var i = 0; i < 500; i++) '+line $i'].join('\n');
    await tester.pumpWidget(
      testApp(Scaffold(body: DiffView(diffText: diff, maxHeight: 280, embedded: true))),
    );
    expect(find.text('+line 0'), findsOneWidget);
    expect(find.text('+line 499'), findsNothing);
    expect(find.textContaining('查看全部'), findsOneWidget);

    await tester.ensureVisible(find.textContaining('查看全部'));
    await tester.tap(find.textContaining('查看全部'));
    await tester.pumpAndSettle();
    expect(find.byType(OutputPage), findsOneWidget);
  });
}
