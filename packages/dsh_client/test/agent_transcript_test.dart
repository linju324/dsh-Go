import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';
import 'package:test/test.dart';

typedef Event = Map<String, Object?>;

Event user(int seq, String text, {String id = 'c1', String source = 'user'}) => {
  'type': 'user.message',
  'id': id,
  'anchor': id,
  'seq': seq,
  'time': 1,
  'source': source,
  'text': text,
  'blocks': [],
};

Event call(int seq, String callId, String name, Object args, {Object? presentation, String? parent}) => {
  'type': 'tool.call',
  'seq': seq,
  'turn': 1,
  'step': 1,
  'callId': callId,
  'name': name,
  'argsJson': jsonEncode(args),
  'presentation': ?presentation,
  'parentCallId': ?parent,
  'time': 2,
};

Event result(int seq, String callId, {String text = '', bool error = false, Object? presentation}) => {
  'type': 'tool.result',
  'seq': seq,
  'turn': 1,
  'step': 1,
  'callId': callId,
  'isError': error,
  'time': 3,
  'content': [],
  'text': text,
  'errorText': ?(error ? text : null),
  'presentation': ?presentation,
};

Event turnStart([int turn = 1]) => {'type': 'turn.start', 'turn': turn, 'origin': 'user', 'time': 1};

Event turnEnd(String kind, [int turn = 1]) => {
  'type': 'turn.end',
  'turn': turn,
  'time': 9,
  'reason': {'kind': kind},
};

T only<T>(AgentTranscript transcript) => transcript.items.whereType<T>().single;

void main() {
  test('a reply streams as a draft and settles into the durable message', () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        user(1, 'hi'),
        {'type': 'assistant.attempt.start', 'attemptId': 'a1', 'turn': 1, 'step': 1, 'time': 2},
        {
          'type': 'assistant.delta',
          'attemptId': 'a1',
          'index': 0,
          'time': 2,
          'delta': {'kind': 'text', 'text': 'On it.'},
        },
      ]);
    expect(transcript.running, isTrue);
    final draft = only<AssistantChatItem>(transcript);
    expect((draft.text, draft.streaming), ('On it.', true));

    transcript.apply([
      {
        'type': 'assistant.message',
        'seq': 2,
        'anchor': 'm',
        'attemptId': 'a1',
        'time': 3,
        'canonical': true,
        'blocks': [
          {'type': 'reasoning', 'text': ''},
          {'type': 'text', 'text': 'Done.'},
        ],
        'usage': {'input': 10, 'output': 4},
      },
      turnEnd('completed'),
    ]);
    final reply = only<AssistantChatItem>(transcript);
    expect((reply.text, reply.streaming), ('Done.', false));
    final turn = transcript.turns.single;
    expect(turn.endReason?.isCompleted, isTrue);
    expect(turn.usage.output, 4);
    // The opening prompt sits before the turn, not inside it as a steer.
    expect(only<UserChatItem>(transcript).seq, lessThan(turn.startSeq));
    expect(reply.seq, inInclusiveRange(turn.startSeq, turn.endSeq!));
    expect(reply.key, draft.key);
  });

  test('a reply that names no model carries the session\'s at the time', () {
    Map<String, Object?> reply(int seq, [String? model]) => {
      'type': 'assistant.message',
      'seq': seq,
      'attemptId': 'a$seq',
      'time': seq,
      'blocks': [
        {'type': 'text', 'text': 'ok'},
      ],
      'model': ?model,
    };
    final transcript = AgentTranscript()
      ..reset([
        {'type': 'session.ready', 'model': 'gemini-pro'},
        reply(1),
        {'type': 'model.changed', 'model': 'gemini-flash'},
        reply(2),
        reply(3, 'named'),
      ]);
    expect(
      [for (final item in transcript.items.whereType<AssistantChatItem>()) item.model],
      ['gemini-pro', 'gemini-flash', 'named'],
    );
  });

  test('a call keeps its row from streamed arguments to its result', () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        {'type': 'assistant.attempt.start', 'attemptId': 'a1', 'turn': 1, 'step': 1, 'time': 2},
        {
          'type': 'assistant.delta',
          'attemptId': 'a1',
          'time': 2,
          'delta': {'kind': 'tool-args', 'callId': 't', 'name': 'Bash', 'partialJson': '{"command": "l'},
        },
      ]);
    final key = only<ToolChatItem>(transcript).key;
    transcript.apply([
      call(2, 't', 'Bash', {'command': 'ls'}),
    ]);
    expect(only<ToolChatItem>(transcript).key, key);
    transcript.apply([result(3, 't', text: 'a')]);
    expect(only<ToolChatItem>(transcript).key, key);
  });

  group('tools use DSH names and arguments', () {
    ToolChatItem fold(List<Event> events) => only<ToolChatItem>(AgentTranscript()..reset([turnStart(), ...events]));

    test('#4490 image references follow the current tool result and disappear when replaced', () {
      final transcript = AgentTranscript()
        ..reset([
          turnStart(),
          call(2, 't', 'view_image', {'path': 'diagram.png'}),
          {
            ...result(3, 't'),
            'images': [
              {'id': 'diagram'},
            ],
          },
        ]);
      final tool = only<ToolChatItem>(transcript);
      expect(tool.hasAgentImages, isTrue);
      expect(transcript.imagesOf(tool.key).single.id, 'diagram');

      transcript.apply([result(4, 't', error: true, text: 'file removed')]);
      expect(only<ToolChatItem>(transcript).hasAgentImages, isFalse);
      expect(transcript.imagesOf(tool.key), isEmpty);
    });

    test('Claude Bash is a command with its output', () {
      final tool = fold([
        call(2, 't', 'Bash', {'command': 'ls', 'description': 'List'}),
        result(3, 't', text: 'a\nb', presentation: {'card': 'terminal', 'output': 'a\nb', 'exitCode': 0}),
      ]);
      expect((tool.name, jsonDecode(tool.arguments)['command'], tool.resultText), ('bash', 'ls', 'a\nb'));
    });

    test('Codex shell takes its command from the card title; a failing exit is kept', () {
      final tool = fold([
        call(
          2,
          't',
          'shell',
          {
            'command': ['bash', '-lc', 'make'],
          },
          presentation: {'card': 'terminal', 'title': 'make', 'cwd': '/w'},
        ),
        result(3, 't', presentation: {'card': 'terminal', 'output': 'boom', 'exitCode': 2}),
      ]);
      expect((tool.name, jsonDecode(tool.arguments)['command']), ('bash', 'make'));
      expect(tool.resultText, 'boom\n[exit 2]');
    });

    test('a Codex patch becomes old/new blocks per hunk', () {
      final tool = fold([
        call(
          2,
          't',
          'apply_patch',
          {},
          presentation: {
            'card': 'diff',
            'title': 'a.dart',
            'diffs': [
              {'path': 'a.dart', 'patch': '@@ -1,2 +1,2 @@\n keep\n-old\n+new\n', 'change': 'update'},
            ],
          },
        ),
      ]);
      expect(tool.name, 'edit');
      expect(jsonDecode(tool.arguments)['file_path'], 'a.dart');
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'a.dart', 'oldText': 'keep\nold', 'newText': 'keep\nnew'},
      ]);
    });

    test('a Codex patch over several files keeps each path', () {
      final tool = fold([
        call(
          2,
          't',
          'apply_patch',
          {
            'changes': [
              {'path': 'a.dart', 'kind': 'update'},
              {'path': 'b.dart', 'kind': 'update'},
            ],
          },
          presentation: {
            'card': 'diff',
            'diffs': [
              {'path': 'a.dart', 'patch': '@@ -1,1 +1,1 @@\n-a\n+A\n', 'change': 'update'},
              {'path': 'b.dart', 'patch': '@@ -1,1 +1,1 @@\n-b\n+B\n', 'change': 'update'},
            ],
          },
        ),
        result(
          3,
          't',
          presentation: {
            'card': 'diff',
            'diffs': [
              {'path': 'a.dart', 'patch': '@@ -1,1 +1,1 @@\n-a\n+A\n', 'change': 'update'},
              {'path': 'b.dart', 'patch': '@@ -1,1 +1,1 @@\n-b\n+B\n', 'change': 'update'},
            ],
          },
        ),
      ]);
      expect(tool.name, 'edit');
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'a.dart', 'oldText': 'a', 'newText': 'A'},
        {'path': 'b.dart', 'oldText': 'b', 'newText': 'B'},
      ]);
    });

    test('hunks of one file stay separate and all keep the path', () {
      final tool = fold([
        call(
          2,
          't',
          'apply_patch',
          {
            'changes': [
              {'path': 'a.dart', 'kind': 'update'},
            ],
          },
          presentation: {
            'card': 'diff',
            'diffs': [
              {'path': 'a.dart', 'patch': '@@ -1,1 +1,1 @@\n-a\n+A\n@@ -5,1 +5,1 @@\n-e\n+E\n', 'change': 'update'},
            ],
          },
        ),
      ]);
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'a.dart', 'oldText': 'a', 'newText': 'A'},
        {'path': 'a.dart', 'oldText': 'e', 'newText': 'E'},
      ]);
    });

    test('a pure insertion hunk is not taken for a new file', () {
      Object diff() => {
        'card': 'diff',
        'diffs': [
          {'path': 'a.dart', 'patch': '@@ -0,0 +1,1 @@\n+inserted\n', 'change': 'update'},
        ],
      };
      final tool = fold([
        call(2, 't', 'apply_patch', {
          'changes': [
            {'path': 'a.dart', 'kind': 'update'},
          ],
        }, presentation: diff()),
        result(3, 't', presentation: diff()),
      ]);
      expect(tool.name, 'edit');
      expect((tool.meta! as Map).containsKey('operation'), isFalse);
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'a.dart', 'newText': 'inserted'},
      ]);
    });

    test('a deleted file keeps its path', () {
      final diff = {'path': 'old.txt', 'oldText': 'gone\n', 'newText': ''};
      final tool = fold([
        call(
          2,
          't',
          'apply_patch',
          {
            'changes': [
              {'path': 'old.txt', 'kind': 'delete'},
            ],
          },
          presentation: {
            'card': 'diff',
            'diffs': [diff],
          },
        ),
        result(
          3,
          't',
          presentation: {
            'card': 'diff',
            'diffs': [diff],
          },
        ),
      ]);
      expect(tool.name, 'edit');
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'old.txt', 'oldText': 'gone\n', 'newText': ''},
      ]);
    });

    test('a single-file Codex add converts to write and keeps its path', () {
      final tool = fold([
        call(
          2,
          't',
          'apply_patch',
          {
            'changes': [
              {'path': 'new.txt', 'kind': 'add'},
            ],
          },
          presentation: {
            'card': 'diff',
            'title': 'new.txt',
            'diffs': [
              {'path': 'new.txt', 'oldText': null, 'newText': 'hello\n', 'newStart': 1},
            ],
          },
        ),
        result(
          3,
          't',
          presentation: {
            'card': 'diff',
            'diffs': [
              {'path': 'new.txt', 'oldText': null, 'newText': 'hello\n'},
            ],
          },
        ),
      ]);
      expect(tool.name, 'write');
      expect((tool.meta! as Map)['operation'], 'create');
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'new.txt', 'newText': 'hello\n'},
      ]);
    });

    test('a Host patch with one Add File converts to write', () {
      final tool = fold([
        call(
          2,
          't',
          'apply_patch',
          {'input': '*** Begin Patch\n*** Add File: new.txt\n+hello\n*** End Patch\n'},
          presentation: {
            'card': 'diff',
            'diffs': [
              {'path': 'new.txt', 'oldText': null, 'newText': 'hello\n'},
            ],
          },
        ),
      ]);
      expect(tool.name, 'write');
      expect((tool.meta! as Map)['operation'], 'create');
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'new.txt', 'newText': 'hello\n'},
      ]);
    });
    test('a snippet Edit keeps its diff in meta even without a call diff', () {
      final tool = fold([
        call(2, 't', 'Edit', {'file_path': 'a.dart', 'old_string': 'x', 'new_string': 'y'}),
        result(
          3,
          't',
          presentation: {
            'card': 'diff',
            'diffs': [
              {'path': 'a.dart', 'oldText': 'whole file', 'newText': 'new whole file'},
            ],
          },
        ),
      ]);
      expect(tool.name, 'edit');
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'a.dart', 'oldText': 'x', 'newText': 'y'},
      ]);
    });

    test('a Write result marks only a missing old file as create', () {
      Object? metaFor(Object? oldText) => fold([
        call(2, 't', 'Write', {'file_path': 'a.txt', 'content': 'new'}),
        result(
          3,
          't',
          presentation: {
            'card': 'diff',
            'diffs': [
              {'path': 'a.txt', 'oldText': oldText, 'newText': 'new'},
            ],
          },
        ),
      ]).meta;
      expect((metaFor(null) as Map)['operation'], 'create');
      expect((metaFor('') as Map).containsKey('operation'), isFalse);
    });

    test('a mixed Codex patch marks its added path', () {
      Object presentation() => {
        'card': 'diff',
        'diffs': [
          {'path': 'new.txt', 'oldText': null, 'newText': 'hello\n'},
          {'path': 'old.txt', 'patch': '@@ -1,1 +1,1 @@\n-a\n+b\n', 'change': 'update'},
        ],
      };
      final tool = fold([
        call(2, 't', 'apply_patch', {
          'changes': [
            {'path': 'new.txt', 'kind': 'add'},
            {'path': 'old.txt', 'kind': 'update'},
          ],
        }, presentation: presentation()),
        result(3, 't', presentation: presentation()),
      ]);
      expect(tool.name, 'edit');
      final meta = tool.meta! as Map;
      expect(meta['createdPaths'], ['new.txt']);
      expect(meta['diffs'], [
        {'path': 'new.txt', 'newText': 'hello\n'},
        {'path': 'old.txt', 'oldText': 'a', 'newText': 'b'},
      ]);
    });

    test('a mixed Host patch marks its added path', () {
      Object presentation() => {
        'card': 'diff',
        'diffs': [
          {'path': 'new.txt', 'oldText': null, 'newText': 'hello\n'},
          {'path': 'old.txt', 'patch': '@@ -1,1 +1,1 @@\n-a\n+b\n', 'change': 'update'},
        ],
      };
      final tool = fold([
        call(2, 't', 'apply_patch', {
          'input':
              '*** Begin Patch\n*** Add File: new.txt\n+hello\n*** Update File: old.txt\n@@\n-a\n+b\n*** End Patch\n',
        }, presentation: presentation()),
        result(3, 't', presentation: presentation()),
      ]);
      expect(tool.name, 'edit');
      expect((tool.meta! as Map)['createdPaths'], ['new.txt']);
    });

    test('a Claude Read result becomes the numbered read window', () {
      final tool = fold([
        call(2, 't', 'Read', {'file_path': '/w/a.txt'}),
        result(
          3,
          't',
          presentation: {
            'card': 'read',
            'path': '/w/a.txt',
            'content': [
              {'type': 'text', 'text': '     1→first\n     2→second'},
            ],
          },
        ),
      ]);
      expect(tool.name, 'read');
      expect((tool.meta! as Map)['lines'], [
        {'number': 1, 'text': 'first'},
        {'number': 2, 'text': 'second'},
      ]);
    });

    test('ACP diffs ride in structured', () {
      final tool = fold([
        call(2, 't', 'Write file', {}),
        {
          ...result(3, 't'),
          'structured': {
            'diffs': [
              {'path': 'n.txt', 'oldText': null, 'newText': 'hello'},
            ],
          },
        },
      ]);
      expect((tool.meta! as Map)['diffs'], [
        {'path': 'n.txt', 'newText': 'hello'},
      ]);
    });

    test("Claude's task list is the dock's, not a row", () {
      final transcript = AgentTranscript()
        ..reset([
          turnStart(),
          call(2, 't', 'TaskCreate', {'subject': 'x'}),
          {
            'type': 'todo.write',
            'items': [
              {'content': 'x', 'status': 'pending'},
            ],
          },
        ]);
      expect(transcript.items, isEmpty);
      expect(transcript.todos.single.content, 'x');
    });
  });

  test('a permission waits on its tool row and is declined', () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        call(2, 't', 'Bash', {'command': 'rm -rf build'}),
        {
          'type': 'permission.request',
          'request': {
            'requestId': 'p1',
            'toolName': 'Bash',
            'callId': 't',
            'options': [
              {'id': 'y', 'kind': 'allow-once'},
              {'id': 'n', 'kind': 'reject'},
            ],
          },
        },
      ]);
    final waiting = only<ToolChatItem>(transcript);
    expect(waiting.status, ToolStatus.awaitingApproval);
    expect(waiting.pendingApproval?.eventId, 'p1');

    transcript.apply([
      {'type': 'permission.settled', 'requestId': 'p1', 'outcome': 'rejected'},
      result(3, 't', text: 'denied', error: true),
    ]);
    final settled = only<ToolChatItem>(transcript);
    expect((settled.status, settled.pendingApproval), (ToolStatus.denied, null));
    expect(transcript.approvals, isEmpty);
  });

  for (final outcome in [ApprovalOutcome.rejected, ApprovalOutcome.cancelled, ApprovalOutcome.unavailable]) {
    test('the agent keeps an explicit ${outcome.name} outcome through the failed tool result', () {
      final transcript = AgentTranscript()
        ..reset([
          turnStart(),
          call(2, 't', 'read', {}),
          {
            'type': 'permission.request',
            'request': {'requestId': 'p1', 'toolName': 'read', 'callId': 't'},
          },
          {'type': 'permission.settled', 'requestId': 'p1', 'outcome': outcome.name},
        ]);
      expect(only<ToolChatItem>(transcript).approvalOutcome, outcome);
      transcript.apply([result(3, 't', text: 'stopped', error: true)]);
      final tool = only<ToolChatItem>(transcript);
      expect((tool.status, tool.approvalOutcome, tool.pendingApproval), (ToolStatus.denied, outcome, null));
    });
  }

  test('a late cancellation cannot overwrite a newer approval waiting on the same tool', () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        call(2, 't', 'read', {}),
        for (final id in ['first', 'second'])
          {
            'type': 'permission.request',
            'request': {'requestId': id, 'toolName': 'read', 'callId': 't'},
          },
        {'type': 'permission.settled', 'requestId': 'first', 'outcome': 'cancelled'},
      ]);
    final waiting = only<ToolChatItem>(transcript);
    expect((waiting.status, waiting.pendingApproval?.eventId), (ToolStatus.awaitingApproval, 'second'));
    transcript.apply([
      {'type': 'permission.settled', 'requestId': 'second', 'outcome': 'allow-once'},
      result(3, 't', text: 'ok'),
    ]);
    final finished = only<ToolChatItem>(transcript);
    expect((finished.status, finished.approvalOutcome, finished.pendingApproval), (ToolStatus.succeeded, null, null));
    expect(transcript.approvals, isEmpty);
  });

  test('a plan review keeps its intent and detail', () {
    final transcript = AgentTranscript()
      ..reset([
        {
          'type': 'question.request',
          'request': {
            'requestId': 'q',
            'questions': [
              {
                'question': 'Ready to code?',
                'detail': '# Plan',
                'options': [
                  {'label': 'Yes'},
                  {'label': 'Keep planning'},
                ],
                'intent': {'kind': 'plan-review', 'approve': 'Yes', 'decline': 'Keep planning'},
              },
            ],
          },
        },
      ]);
    final question = transcript.questions.single.questions.single;
    expect((question.id, question.detail, question.intent?['kind']), ('q0', '# Plan', 'plan-review'));
  });

  test("a subagent's events fill its lane, not the main list", () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        call(2, 'call1', 'Agent', {'description': 'Explore', 'prompt': 'look'}),
        // Claude names the lane by its call, then reports a separate task id.
        {
          'type': 'subagent.start',
          'agentId': 'task9',
          'parentCallId': 'call1',
          'description': 'Explore',
          'model': 'haiku',
          'background': false,
          'time': 2,
        },
        call(3, 'inner', 'Grep', {'pattern': 'TODO'}, parent: 'call1'),
        {'type': 'subagent.progress', 'agentId': 'task9', 'parentCallId': 'call1', 'lastTool': 'Grep', 'time': 3},
        {
          'type': 'subagent.end',
          'agentId': 'task9',
          'parentCallId': 'call1',
          'status': 'completed',
          'summary': 'found 3',
          'time': 4,
        },
      ]);
    final row = only<ToolChatItem>(transcript);
    expect((row.name, (row.meta! as Map)['subagentId']), ('subagent', 'call1'));
    final lane = transcript.lanes['call1']!;
    expect(
      (lane.agentId, lane.model, lane.lastTool, lane.status, lane.summary),
      ('task9', 'haiku', 'Grep', 'completed', 'found 3'),
    );
    expect(lane.transcript.items.whereType<ToolChatItem>().single.name, 'grep');
  });

  test('subagents form a tree under the one that sent them out', () {
    Map<String, Object?> start(String call, String agent, {String? parent}) => {
      'type': 'subagent.start',
      'agentId': agent,
      'parentCallId': call,
      'description': agent,
      'parentAgentId': ?parent,
      'depth': parent == null ? 1 : 2,
      'time': 1,
    };
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        start('c1', 'scout'),
        start('c2', 'tester'),
        start('c3', 'scout-child', parent: 'scout'),
        // Its sender is not listed: it stands at the top.
        start('c4', 'stray', parent: 'gone'),
      ]);
    expect(
      [for (final row in transcript.laneTree) (row.lane.agentId, row.indent)],
      [('scout', 0), ('scout-child', 1), ('tester', 0), ('stray', 0)],
    );
  });

  test('a queued message that was let go keeps its words until they go out', () {
    Map<String, Object?> queue(List<String> texts, {List<String> dropped = const []}) => {
      'type': 'pending.changed',
      'items': [
        for (final text in texts) {'id': 'id-$text', 'text': text, 'placement': 'followup'},
      ],
      'dropped': dropped,
    };
    final transcript = AgentTranscript()
      ..reset([
        queue(['a', 'b']),
        queue(['b'], dropped: ['id-a']),
        queue([]),
      ]);
    expect([for (final q in transcript.queued) (q.text, q.dropped)], [('a', true)]);
    transcript.apply([
      {'type': 'user.message', 'id': 'again', 'seq': 9, 'text': 'a'},
    ]);
    expect(transcript.queued, isEmpty);
  });

  test('a message between agents is told twice and keeps its text', () {
    Map<String, Object?> told(Map<String, Object?> message) => {
      'type': 'agent.message',
      'message': {'messageId': 'm1', 'via': 'agent-relay', 'observedAt': 5, ...message},
    };
    final transcript = AgentTranscript()
      ..reset([
        told({'from': 'scout', 'to': 'tester', 'text': 'look in auth/', 'state': 'issued'}),
        told({'text': '', 'state': 'delivered'}),
      ]);
    final relay = transcript.relays.single;
    expect((relay.from, relay.to, relay.text, relay.state), ('scout', 'tester', 'look in auth/', 'delivered'));
  });

  test('a plan stays on record once its card is answered', () {
    final transcript = AgentTranscript()
      ..reset([
        {
          'type': 'question.request',
          'time': 1000,
          'request': {
            'requestId': 'q',
            'questions': [
              {
                'question': 'Ready?',
                'detail': '# Plan',
                'intent': {'kind': 'plan-review'},
              },
            ],
          },
        },
      ]);
    expect(transcript.plans.single.open, isTrue);
    transcript.apply([
      {'type': 'question.settled', 'requestId': 'q'},
    ]);
    final plan = transcript.plans.single;
    expect((plan.text, plan.open, plan.time?.millisecondsSinceEpoch), ('# Plan', false, 1000));
    expect(transcript.questions, isEmpty);
  });

  test('old agy hosts can omit todo.write after a successful update_steps with done', () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        {
          'type': 'todo.write',
          'items': [
            {'content': 'old', 'status': 'pending'},
          ],
        },
        call(
          1,
          'plan',
          'update_steps',
          {
            'steps': [
              for (final status in ['done', 'skipped', 'failed', 'pending', 'in_progress', 'unknown'])
                {'title': status, 'status': status},
              {'status': 'done'},
            ],
          },
          presentation: {'card': 'todo'},
        ),
      ]);
    expect(transcript.todos.single.content, 'old');
    transcript.apply([result(2, 'plan')]);
    expect(transcript.todos.map((step) => step.status), [
      'completed',
      'completed',
      'pending',
      'pending',
      'in_progress',
      'pending',
    ]);
    expect(transcript.items.whereType<ToolChatItem>(), isEmpty);
    transcript.apply([
      call(3, 'rejected', 'update_steps', {'steps': []}, presentation: {'card': 'todo'}),
      result(4, 'rejected', error: true),
    ]);
    expect(transcript.todos, hasLength(6));
    transcript.apply([
      call(5, 'next', 'update_steps', {'steps': []}, presentation: {'card': 'todo'}),
      result(6, 'next'),
    ]);
    expect(transcript.todos, isEmpty);
  });

  test('an explicit todo.write remains authoritative and aborted calls do not leak into replay', () {
    final transcript = AgentTranscript();
    final update = call(
      1,
      'steps',
      'update_steps',
      {
        'steps': [
          {'title': 'local', 'status': 'done'},
        ],
      },
      presentation: {'card': 'todo'},
    );
    transcript.reset([
      turnStart(),
      update,
      result(2, 'steps'),
      {
        'type': 'todo.write',
        'items': [
          {'content': 'host', 'status': 'pending'},
        ],
      },
    ]);
    expect(transcript.todos.single.content, 'host');
    transcript.apply([update, turnEnd('interrupted'), turnStart(2), result(3, 'steps')]);
    expect(transcript.todos.single.content, 'host');
    transcript.apply([update]);
    transcript.reset([result(4, 'steps')]);
    expect(transcript.todos, isEmpty);
  });

  test('Claude local command placeholders never replace the last real model during live use or replay', () {
    final transcript = AgentTranscript();
    const selected = 'ccs-claude-demo--flash[1m]';
    final events = [
      {'type': 'session.ready', 'model': selected},
      {'type': 'model.changed', 'model': '<synthetic>'},
    ];
    transcript.reset([events.first]);
    transcript.apply([events.last]);
    expect(transcript.model, selected);
    transcript.reset(events);
    expect(transcript.model, selected);
  });

  test("only a Codex spawn opens a lane; agy's step list is not a row", () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        call(2, 'spawn', 'collab_agent', {'tool': 'spawnAgent', 'prompt': 'look'}),
        call(3, 'wait', 'collab_agent', {'tool': 'wait'}),
        call(4, 'steps', 'update_steps', {'steps': <Object?>[]}),
      ]);
    expect(
      [for (final row in transcript.items.whereType<ToolChatItem>()) (row.callId, (row.meta as Map?)?['subagentId'])],
      [('spawn', 'spawn'), ('wait', null)],
    );
  });

  test('a live session names its running turn for a cancel', () {
    final running = AgentLiveSession.fromJson({
      'key': 'codex/s1',
      'instanceId': 'i1',
      'activeTurn': {'turn': 3, 'turnToken': 7},
    });
    expect(running.turn, (instanceId: 'i1', turnToken: 7));
    expect(AgentLiveSession.fromJson({'key': 'codex/s1', 'instanceId': 'i1', 'activeTurn': null}).turn, isNull);
  });

  test('an input the backend claims without a user message is recorded', () {
    final transcript = AgentTranscript()
      ..reset([
        {
          'type': 'pending.changed',
          'items': [],
          'claimed': ['m1'],
        },
      ]);
    expect((transcript.recorded('m1'), transcript.recorded('m2')), (true, false));
  });

  test('a full reset leaves nothing of the previous session', () {
    final transcript = AgentTranscript()
      ..reset([
        {
          'type': 'goal.change',
          'goal': {'objective': 'ship it', 'phase': 'active'},
        },
        {'type': 'context.usage', 'used': 10, 'max': 100},
        {
          'type': 'todo.write',
          'items': [
            {'content': 'a', 'status': 'pending'},
          ],
        },
      ]);
    expect(transcript.contextUsed, 10);
    transcript.reset(const []);
    expect((transcript.goal, transcript.contextUsed, transcript.contextMax, transcript.cost), (null, null, null, null));
    expect(transcript.todos, isEmpty);
  });

  test('compaction, command output and background tasks are kept aside', () {
    final transcript = AgentTranscript()
      ..reset([
        {'type': 'compaction.start', 'trigger': 'manual', 'cancellable': false, 'time': 1},
        {'type': 'compaction.end', 'ok': true, 'preTokens': 9000, 'postTokens': 1200, 'time': 2},
        user(3, 'Summary of the work so far', id: 'k', source: 'compaction'),
        user(4, 'diff --git', id: 'o', source: 'command-output'),
        {
          'type': 'task.start',
          'taskId': 'job',
          'kind': 'shell',
          'description': 'dev server',
          'background': true,
          'time': 5,
        },
        {'type': 'task.output', 'taskId': 'job', 'text': 'listening', 'time': 6},
      ]);
    expect(transcript.items, isEmpty);
    final compaction = transcript.compactions.single;
    expect((compaction.done, compaction.summary, transcript.contextUsed), (true, 'Summary of the work so far', 1200));
    expect(transcript.outputs.single.text, 'diff --git');
    final task = transcript.tasks.single;
    expect((task.live, task.output), (true, 'listening'));
  });

  test('an explicit abort stays distinct from an unexpected interruption on replay', () {
    final transcript = AgentTranscript()..reset([turnStart(), turnEnd('aborted')]);
    expect(only<NoticeChatItem>(transcript).kind, 'aborted');
    expect(transcript.turns.single.endReason?.kind, 'aborted');
  });

  test('#4626 only the known Codex login hint gets a local instruction', () {
    final transcript = AgentTranscript()
      ..reset([
        {'type': 'notice', 'level': 'error', 'key': 'codex-hint:auth', 'text': 'auth response'},
        {'type': 'notice', 'level': 'error', 'key': 'codex-hint:auth', 'text': 'replacement body'},
        {'type': 'notice', 'level': 'error', 'key': 'codex-hint:other', 'text': 'provider failure'},
      ]);
    final notices = transcript.items.whereType<NoticeChatItem>();
    expect(notices.map((n) => (n.kind, n.text)), [('codex-login', ''), ('error', 'provider failure')]);
  });

  test('a cancelled turn closes the draft and leaves one notice; keyed notices replace', () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        {'type': 'assistant.attempt.start', 'attemptId': 'a1', 'turn': 1, 'step': 1, 'time': 2},
        {'type': 'notice', 'level': 'warning', 'text': 'retry 1', 'key': 'retry'},
        {'type': 'notice', 'level': 'warning', 'text': 'retry 2', 'key': 'retry'},
        turnEnd('interrupted'),
      ]);
    final draft = only<AssistantChatItem>(transcript);
    expect((draft.streaming, draft.interrupted), (false, true));
    final notices = transcript.items.whereType<NoticeChatItem>().toList();
    expect(notices.map((n) => (n.kind, n.text)), [('warning', 'retry 2'), ('interrupted', '')]);
    expect(transcript.items.map((i) => i.key).toSet(), hasLength(transcript.items.length));
  });

  test('permission options read label with fallback to name and expose allowAlwaysLabel', () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(),
        call(2, 't1', 'Bash', {'command': 'npm test'}),
        {
          'type': 'permission.request',
          'request': {
            'requestId': 'p1',
            'toolName': 'Bash',
            'callId': 't1',
            'options': [
              {'id': 'once', 'kind': 'allow-once', 'label': 'Allow once'},
              {'id': 'always', 'kind': 'allow-always', 'label': 'Always allow npm test'},
              {'id': 'legacy', 'kind': 'reject', 'name': 'Deny legacy'},
            ],
          },
        },
        call(3, 't2', 'Bash', {'command': 'rm -rf tmp'}),
        {
          'type': 'permission.request',
          'request': {
            'requestId': 'p2',
            'toolName': 'Bash',
            'callId': 't2',
            'options': [
              {'id': 'once', 'kind': 'allow-once', 'label': 'Allow once'},
              {'id': 'always-blank', 'kind': 'allow-always', 'label': '   '},
            ],
          },
        },
      ]);
    final p1 = transcript.approvals.singleWhere((a) => a.eventId == 'p1');
    final p2 = transcript.approvals.singleWhere((a) => a.eventId == 'p2');
    expect(p1.agentOptions, [
      (id: 'once', kind: 'allow-once', label: 'Allow once'),
      (id: 'always', kind: 'allow-always', label: 'Always allow npm test'),
      (id: 'legacy', kind: 'reject', label: 'Deny legacy'),
    ]);
    expect(p1.offersAllowAlways, isTrue);
    expect(p1.allowAlwaysLabel, 'Always allow npm test');
    expect(p2.offersAllowAlways, isTrue);
    expect(p2.allowAlwaysLabel, isNull);
  });

  test('transcript tracks syntheticBypass across session.ready, mode.changed, and reset', () {
    final transcript = AgentTranscript()
      ..reset([
        {'type': 'session.ready', 'permissionMode': 'bypassPermissions', 'syntheticBypass': true},
      ]);
    expect((transcript.mode, transcript.syntheticBypass), ('bypassPermissions', true));

    transcript.apply([
      {'type': 'mode.changed', 'modeId': 'default'},
    ]);
    expect((transcript.mode, transcript.syntheticBypass), ('default', false));

    transcript.apply([
      {'type': 'mode.changed', 'modeId': 'bypassPermissions', 'synthetic': true},
    ]);
    expect((transcript.mode, transcript.syntheticBypass), ('bypassPermissions', true));

    // Also tolerates `mode` key on `mode.changed`.
    transcript.apply([
      {'type': 'mode.changed', 'mode': 'plan'},
    ]);
    expect((transcript.mode, transcript.syntheticBypass), ('plan', false));

    transcript.reset(const []);
    expect((transcript.mode, transcript.syntheticBypass), (null, false));
  });

  test('turn.start enters running from disposed and non-idle statuses while preserving requires-action', () {
    final transcript = AgentTranscript()
      ..reset([
        {'type': 'session.status', 'status': 'disposed'},
      ]);
    expect(transcript.running, isFalse);

    transcript.apply([turnStart(1)]);
    expect((transcript.status, transcript.running), ('running', true));

    transcript.apply([
      {'type': 'session.status', 'status': 'requires-action'},
      turnStart(2),
    ]);
    expect((transcript.status, transcript.running), ('requires-action', true));

    transcript.apply([turnEnd('completed', 2)]);
    expect((transcript.status, transcript.running), ('idle', false));
  });

  test('#4009 idle reconciliation closes missing ends without changing already finished turns', () {
    final log = AgentTranscript()..apply([turnStart(1), turnStart(2), turnEnd('completed', 1), turnStart(3)]);
    expect(log.running, isTrue);
    expect(log.settleRunning(), isTrue);
    expect(log.running, isFalse);
    expect(log.turns.every((t) => !t.running), isTrue);
    expect(log.turns.first.endReason, isNotNull);
    expect(log.turns.last.endReason, isNull);
    expect(log.settleRunning(), isFalse);
  });

  test('active streaming and tool events recover running after trimmed turn.start or out-of-order idle', () {
    // Mid-turn reset whose log was trimmed past turn.start: streaming draft restores running.
    final trimmed = AgentTranscript()
      ..reset([
        {'type': 'assistant.attempt.start', 'attemptId': 'a1', 'turn': 1, 'step': 2, 'time': 2},
        {
          'type': 'assistant.delta',
          'attemptId': 'a1',
          'index': 0,
          'time': 3,
          'delta': {'kind': 'reasoning', 'text': 'thinking...'},
        },
      ]);
    expect((trimmed.status, trimmed.running), ('running', true));
    trimmed.apply([turnEnd('completed', 1)]);
    expect((trimmed.status, trimmed.running), ('idle', false));

    // Out-of-order session.status: idle while turn keeps streaming deltas / tools recovers immediately.
    final transcript = AgentTranscript()
      ..reset([
        turnStart(1),
        {'type': 'session.status', 'status': 'idle'},
      ]);
    expect(transcript.running, isFalse);

    transcript.apply([
      {
        'type': 'assistant.delta',
        'attemptId': 'a2',
        'index': 0,
        'time': 4,
        'delta': {'kind': 'reasoning', 'text': 'still going'},
      },
    ]);
    expect((transcript.status, transcript.running), ('running', true));

    transcript.apply([
      {'type': 'session.status', 'status': 'idle'},
      call(5, 't1', 'Bash', {'command': 'ls'}),
    ]);
    expect((transcript.status, transcript.running), ('running', true));

    transcript.apply([
      {'type': 'session.status', 'status': 'idle'},
      {'type': 'tool.output', 'callId': 't1', 'text': 'out'},
    ]);
    expect((transcript.status, transcript.running), ('running', true));

    transcript.apply([
      {'type': 'session.status', 'status': 'idle'},
      {
        'type': 'assistant.delta',
        'attemptId': 'a3',
        'index': 0,
        'time': 6,
        'delta': {'kind': 'tool-args', 'callId': 't2', 'name': 'Write', 'partialJson': '{"file_path":"a.dart"'},
      },
    ]);
    expect((transcript.status, transcript.running), ('running', true));

    transcript.apply([turnEnd('completed', 1)]);
    expect((transcript.status, transcript.running), ('idle', false));
  });

  test('settled, late, background, subagent, and disposed events never cause false running', () {
    final transcript = AgentTranscript()
      ..reset([
        turnStart(1),
        {'type': 'assistant.attempt.start', 'attemptId': 'a1', 'turn': 1, 'step': 1, 'time': 2},
        {
          'type': 'assistant.message',
          'seq': 1,
          'attemptId': 'a1',
          'time': 3,
          'canonical': true,
          'blocks': [
            {'type': 'text', 'text': 'done'},
          ],
        },
        call(2, 't1', 'Bash', {'command': 'echo ok'}),
        result(3, 't1', text: 'ok'),
        turnEnd('completed', 1),
      ]);
    expect(transcript.running, isFalse);

    // Late deltas/output on settled rows, background task output, and subagent lane calls stay idle.
    transcript.apply([
      {
        'type': 'assistant.delta',
        'attemptId': 'a1',
        'index': 0,
        'time': 4,
        'delta': {'kind': 'text', 'text': 'late'},
      },
      {
        'type': 'assistant.delta',
        'attemptId': 'a1',
        'index': 0,
        'time': 5,
        'delta': {'kind': 'tool-args', 'callId': 't1', 'name': 'Bash', 'partialJson': '{}'},
      },
      {'type': 'tool.output', 'callId': 't1', 'text': 'late output'},
      {'type': 'task.start', 'taskId': 'bg1', 'kind': 'shell', 'description': 'watch', 'time': 6},
      {'type': 'task.output', 'taskId': 'bg1', 'text': 'tick', 'time': 7},
      call(4, 'sub1', 'Read', {'file_path': 'a.dart'}, parent: 'lane1'),
    ]);
    expect((transcript.status, transcript.running), ('idle', false));

    // Explicit session.status: idle without turn.end (e.g. backend systemError) settles to idle.
    transcript.apply([
      turnStart(2),
      {'type': 'session.status', 'status': 'idle'},
    ]);
    expect((transcript.status, transcript.running), ('idle', false));

    // requires-action and disposed are not clobbered by streaming deltas.
    transcript.apply([
      {'type': 'session.status', 'status': 'requires-action'},
      {'type': 'assistant.attempt.start', 'attemptId': 'a2', 'turn': 2, 'step': 1, 'time': 8},
    ]);
    expect(transcript.status, 'requires-action');

    transcript.apply([
      {'type': 'session.status', 'status': 'disposed'},
      {
        'type': 'assistant.delta',
        'attemptId': 'a2',
        'index': 0,
        'time': 9,
        'delta': {'kind': 'text', 'text': 'late after dispose'},
      },
    ]);
    expect((transcript.status, transcript.running), ('disposed', false));
  });
}
