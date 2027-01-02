import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';

import '../../l10n/l10n.dart';
import '../common/tool_glyph.dart';
import 'dsh_ui/dsh_ui_model.dart' show DshUiParse, DshUiParsed;
import 'dsh_ui/dsh_ui_plugin.dart';
import 'dsh_ui/intelligent_ui_card.dart';
import '../../state/sessions_state.dart' show localWorkspaceDir;
import 'render/code_block.dart' show languageForPath;
import 'render/diff_view.dart';
import 'widgets/peer_message.dart' show peerName;

/// 插件工具的原生卡片(结果 meta 里的 `dsh-go/view`,见
/// `docs/design/native-plugins-views.md` §8):null = 没有;
/// `DshUiInvalid` = 有但画不了。只在成功的调用上读;解析按 meta 对象缓存。
DshUiParse? toolCardParse(ToolChatItem item) {
  if (item.status != ToolStatus.succeeded) return null;
  final meta = item.meta;
  if (meta is! Map) return null;
  if (meta.containsKey(toolCardViewKey)) {
    return parsePluginView(meta[toolCardViewKey], budget: PluginViewBudget.toolCard);
  }
  if (meta['ok'] != true || (item.name != 'ui_render' && item.name != 'ui_compose')) return null;
  // The same meta can accompany different arguments. Cache by call and let
  // parsePluginView re-parse on locale or theme changes as usual.
  final (view,) = _intelligentCards[item] ??= (
    intelligentUiCard(
      meta['normalized'] ?? meta['ui'] ?? ToolView._decode(item.arguments),
      compose: item.name == 'ui_compose',
    ),
  );
  if (view == null) return null;
  final parsed = parsePluginView(view, budget: PluginViewBudget.toolCard);
  return parsed is DshUiParsed && completeIntelligentUiCard(parsed.view.root) ? parsed : null;
}

final _intelligentCards = Expando<(Map<String, Object?>?,)>('intelligent ui');

/// 生成的图片 / 视频(结果 meta 里的 `dsh-go/media`,见
/// `docs/design/media-generation.md` §2.5):null = 没有。任何状态都读(视频
/// 先回一张「生成中」,失败也带原因);解析按 meta 对象缓存。
MediaMeta? toolMedia(ToolChatItem item) {
  final meta = item.meta;
  if (meta is! Map || !meta.containsKey(mediaMetaKey)) return null;
  final cached = _media[meta];
  if (cached != null) return cached.$1;
  final parsed = MediaMeta.fromToolMeta(meta);
  _media[meta] = (parsed,);
  return parsed;
}

final _media = Expando<(MediaMeta?,)>('media');

typedef QuestionReply = ({String id, String question, String answer});

final _questionReplies = Expando<List<QuestionReply>>('question replies');

/// A durable receipt, only from a successful question tool's saved answer.
/// Unknown/malformed results retain the ordinary raw tool detail.
List<QuestionReply> toolQuestionReplies(ToolChatItem item) {
  if (item.name != 'ask_user_question' || item.status != ToolStatus.succeeded) return const [];
  return _questionReplies[item] ??= _parseQuestionReplies(item);
}

List<QuestionReply> _parseQuestionReplies(ToolChatItem item) {
  final questions = ToolView._decode(item.arguments)?['questions'];
  final answers = ToolView._decode(item.resultText)?['answers'];
  if (questions is! List || answers is! List || answers.isEmpty) return const [];
  final labels = <String, String>{};
  for (final question in questions) {
    if (question is! Map) return const [];
    final id = question['id'];
    final text = question['question'];
    if (id is! String || id.isEmpty || text is! String || text.trim().isEmpty || labels.containsKey(id)) {
      return const [];
    }
    final header = question['header'];
    labels[id] = header is String && header.trim().isNotEmpty ? header : text;
  }
  final replies = <QuestionReply>[];
  final seen = <String>{};
  for (final answer in answers) {
    if (answer is! Map) return const [];
    final id = answer['id'];
    final selected = answer['selected'];
    final custom = answer['custom'];
    if (id is! String ||
        !labels.containsKey(id) ||
        !seen.add(id) ||
        selected is! List ||
        selected.any((value) => value is! String || value.trim().isEmpty) ||
        (custom != null && custom is! String)) {
      return const [];
    }
    final text = [...selected.cast<String>(), if (custom is String && custom.trim().isNotEmpty) custom].join('\n');
    if (text.isEmpty) return const [];
    replies.add((id: id, question: labels[id]!, answer: text));
  }
  return List.unmodifiable(replies);
}

/// 这次调用带了一张画得出来的原生卡片(插件卡片、媒体卡或提问回执)。
bool hasToolCard(ToolChatItem item) =>
    toolCardParse(item) is DshUiParsed || toolMedia(item) != null || toolQuestionReplies(item).isNotEmpty;

/// A call to another agent on this host; one that waits for the person's yes is
/// an ordinary row, because its approval hangs there.
bool isPeerTool(ToolChatItem item) =>
    item.name.startsWith('peers') &&
    !const {'peers_work', 'peers_later'}.contains(item.name) &&
    item.pendingApproval == null;

/// 带原生卡片的工具调用,卡片画在哪(`ToolCallRow.card`)。
enum ToolCardPlacement {
  /// 工具行里:卡片默认展开,参数和结果收在卡片下的「详情」里。
  inline,

  /// 一轮折叠后留在消息流里的卡片本身(没有工具行)。
  cardOnly,

  /// 折进过程里的那一行:卡片已经在外面了,这里只是普通的工具行。
  rowOnly,
}

final _shellSpawnFailure = RegExp(r'\bspawn (?:/usr/bin/|/bin/)?(?:bash|rg) (?:ENOENT|EACCES)\b');

final _windowsJobInitFailure = RegExp(
  r'Windows Job runner exited with exit code (?:3221225794|0xC0000142)\b',
  caseSensitive: false,
);

/// A denied tool can also mean that approval was unavailable or cancelled.
String toolDenialLabel(L10n l10n, ApprovalOutcome? outcome, {bool expanded = false}) => switch (outcome) {
  ApprovalOutcome.unavailable => l10n.chatToolApprovalUnavailable,
  ApprovalOutcome.cancelled => l10n.commonCancelled,
  ApprovalOutcome.unknown => l10n.chatToolNotApproved,
  _ => expanded ? l10n.chatToolDeclined : l10n.commonDeclined,
};

/// Older hosts only report a sandbox refusal in the error text.
const _sandboxUnavailableMarker = 'no sandbox backend is usable';
const _codeSandboxUnavailableMarker = 'code run failed (sandbox-unavailable)';

// DSH 0.3 keeps what grep / glob found when ripgrep could not read part of the
// tree, and ends the result with this note; the presentation meta does not
// carry the flag, so the text is the only signal.
const _partialSearchMarker = '(Incomplete result: ripgrep reported an error for part of this search';

class ToolFileEntry {
  const ToolFileEntry({
    required this.path,
    this.blocks = const [],
    this.created = false,
    this.deleted = false,
    this.renamedFrom,
    this.newFileText,
  });

  /// 调用里的原始路径。
  final String path;

  /// 这次调用对它的 diff 块(同一文件按顺序)。
  final List<({String? oldText, String newText})> blocks;

  /// 明确的创建:write 的 operation=create,或 apply_patch 的 Add File。
  final bool created;

  /// apply_patch 删除,或 Update 后 Move 走的源路径。
  final bool deleted;

  /// 改名的来源路径(改名后的目标条目上)。
  final String? renamedFrom;

  /// apply_patch 新建文件的正文;write 的正文从参数另取。
  final String? newFileText;
}

/// 路径的最后一段,同时认 `/` 与 `\\`(远端 Windows 主机的路径)。
String pathBaseName(String path) {
  final slash = path.lastIndexOf('/');
  final back = path.lastIndexOf('\\');
  final cut = slash > back ? slash : back;
  return cut < 0 ? path : path.substring(cut + 1);
}

typedef _PatchOp = ({String kind, String path, String? moveTo, String? text});

/// apply_patch 的操作头,按出现顺序。正文只收 Add File 的行。
List<_PatchOp> _patchOps(String input) {
  final ops = <_PatchOp>[];
  String? addPath;
  final addLines = <String>[];
  String? updatePath;
  String? moveTo;

  void flushAdd() {
    if (addPath == null) return;
    final body = addLines.isEmpty ? '' : '${addLines.join('\n')}\n';
    ops.add((kind: 'add', path: addPath!, moveTo: null, text: body));
    addPath = null;
    addLines.clear();
  }

  void flushUpdate() {
    if (updatePath == null) return;
    ops.add((kind: 'update', path: updatePath!, moveTo: moveTo, text: null));
    updatePath = null;
    moveTo = null;
  }

  for (final line in const LineSplitter().convert(input)) {
    if (line.startsWith('*** ')) {
      flushAdd();
      if (line.startsWith('*** Update File: ')) {
        flushUpdate();
        updatePath = line.substring('*** Update File: '.length).trim();
      } else if (line.startsWith('*** Move to: ')) {
        moveTo = line.substring('*** Move to: '.length).trim();
      } else if (line.startsWith('*** Add File: ')) {
        flushUpdate();
        addPath = line.substring('*** Add File: '.length).trim();
      } else if (line.startsWith('*** Delete File: ')) {
        flushUpdate();
        ops.add((kind: 'delete', path: line.substring('*** Delete File: '.length).trim(), moveTo: null, text: null));
      } else {
        flushUpdate();
      }
      continue;
    }
    if (addPath != null && line.startsWith('+')) addLines.add(line.substring(1));
  }
  flushAdd();
  flushUpdate();
  return ops;
}

/// 一次工具调用的展示视图:动词、摘要、命令、diff、read 窗口……
///
/// 全部从 [ToolChatItem] 现算,但 diff(LCS)不便宜,所以惰性 + 由工具行的
/// State 按输入身份复用([matches])。
class ToolView {
  ToolView._(this.item);

  factory ToolView.of(ToolChatItem item, [ToolView? previous]) =>
      previous != null && previous.matches(item) ? previous : ToolView._(item);

  final ToolChatItem item;
  final _locale = AppLocale.current;

  /// 解析后的参数;流式中(JSON 不完整)为 null。用到才解析:活动条每次更新都为上一个工具
  /// 建视图,只读 [command],不该每次把 write 的整份内容解析一遍。
  late final Map<String, Object?>? args = _decode(item.arguments);

  /// 解析后的 JSON 对象结果(非 JSON 对象时为 null)。
  late final Map<String, Object?>? resultJson = _decode(item.resultText);

  String get name => item.name;
  String get canonicalName => ToolGlyphs.canonicalName(name);

  /// 输入没变就复用(结果片段、meta 来自事件对象,身份稳定)。
  bool matches(ToolChatItem other) => _locale == AppLocale.current && sameInput(item, other);

  static bool sameInput(ToolChatItem item, ToolChatItem other) =>
      identical(item, other) ||
      (other.callId == item.callId &&
          other.name == item.name &&
          other.status == item.status &&
          other.arguments == item.arguments &&
          identical(other.resultParts, item.resultParts) &&
          identical(other.subcalls, item.subcalls) &&
          identical(other.meta, item.meta) &&
          other.failure == item.failure &&
          other.pendingApproval?.eventId == item.pendingApproval?.eventId);

  static Map<String, Object?>? _decode(String raw) {
    // An object's JSON ends in `}`. Arguments still streaming mostly don't:
    // skip the parse that would throw on every delta.
    if (!raw.trimRight().endsWith('}')) return null;
    try {
      final value = jsonDecode(raw);
      return value is Map<String, Object?> ? value : null;
    } on FormatException {
      return null;
    }
  }

  static final _argPatterns = <String, RegExp>{};
  static final _escape = RegExp(r'\\(u[0-9a-fA-F]{4}|.)');
  static final _whitespace = RegExp(r'\s+');
  static final _httpScheme = RegExp(r'^https?://');
  static final _numberedLine = RegExp(r'^(\d+): ?(.*)$');
  static const _maxSummaryInput = 512;

  /// 读一个字符串参数;JSON 还没流完时从半截原文里尽量抠出来。
  String? arg(String key) {
    final value = args?[key];
    if (value is String) return value;
    if (args != null) return null;
    final pos = item.arguments.indexOf('"$key"');
    if (pos < 0) return null;
    final pattern = _argPatterns[key] ??= RegExp('"${RegExp.escape(key)}"\\s*:\\s*"((?:[^"\\\\]|\\\\.)*)');
    final match = pattern.matchAsPrefix(item.arguments, pos) ?? pattern.allMatches(item.arguments, pos).firstOrNull;
    if (match == null) return null;
    return _unescape(match.group(1)!);
  }

  static String _unescape(String s) {
    if (!s.contains(r'\')) return s;
    return s.replaceAllMapped(_escape, (m) {
      final e = m.group(1)!;
      return switch (e[0]) {
        'n' => '\n',
        't' => '\t',
        'r' => '',
        'u' when e.length == 5 => String.fromCharCode(int.parse(e.substring(1), radix: 16)),
        _ => e,
      };
    });
  }

  bool get isTerminal => const {'bash', 'pwsh', 'job_output'}.contains(name);

  bool get isActive => switch (item.status) {
    ToolStatus.streaming || ToolStatus.running || ToolStatus.awaitingApproval => true,
    _ => false,
  };

  late final bool _sandboxUnavailable =
      item.status == ToolStatus.failed &&
      (item.failure?.code == 'SANDBOX_UNAVAILABLE' ||
          item.resultText.contains(_sandboxUnavailableMarker) ||
          (item.failure?.reason?.contains(_sandboxUnavailableMarker) ?? false));

  /// A refused shell command may be retried. A failed code runtime must stay
  /// in the error count and keep its original diagnostic in the expanded row.
  bool get sandboxBlocked => name != 'run_code' && _sandboxUnavailable;

  late final bool codeSandboxUnavailable =
      name == 'run_code' &&
      item.status == ToolStatus.failed &&
      (_sandboxUnavailable ||
          item.resultText.contains(_codeSandboxUnavailableMarker) ||
          (item.failure?.reason?.contains(_codeSandboxUnavailableMarker) ?? false));

  late final bool shellSpawnFailed =
      (name == 'bash' || name == 'grep' || name == 'glob') && _shellSpawnFailure.hasMatch(failureText ?? '');

  late final bool windowsJobInitFailed =
      item.status == ToolStatus.failed &&
      (_windowsJobInitFailure.hasMatch(item.failure?.reason ?? '') || _windowsJobInitFailure.hasMatch(item.resultText));

  /// grep / glob 成功了,但有些地方读不了,结果不全(见 [_partialSearchMarker])。
  late final bool searchIncomplete =
      (name == 'grep' || name == 'glob') &&
      item.status == ToolStatus.succeeded &&
      item.resultText.contains(_partialSearchMarker);

  /// The result as shown: an incomplete search without the engine's English
  /// note for the model (the row says it in the person's words), keeping
  /// ripgrep's own lines about what it could not read.
  String get shownResultText {
    if (!searchIncomplete) return item.resultText;
    final at = item.resultText.indexOf(_partialSearchMarker);
    final end = item.resultText.indexOf(')', at);
    return (item.resultText.substring(0, at) + (end < 0 ? '' : item.resultText.substring(end + 1))).trimRight();
  }

  /// 工具行的动词("运行"、"读取"……)。
  String get verb {
    if (name == 'peers_send') {
      if (arg('cancel') != null) return appL10n.peersWithdraw;
      if (arg('reply_to') != null) return appL10n.peersReply;
      final to = arg('to');
      if (to != null) {
        final who = peerName(to);
        return args?['expect_reply'] == false ? appL10n.peersTell(who) : appL10n.peersAsk(who);
      }
    }
    if (name == 'peers_later') {
      if (arg('cancel') != null) return appL10n.peersLaterCancel;
      if (arg('tell') != null) return appL10n.peersLaterTell;
      if (arg('to') case final to?) return appL10n.peersLaterAsk(peerName(to));
    }
    if (name == 'peers_work') {
      return switch (args ?? const {}) {
        {'title': String _} => appL10n.peersWorkOpen,
        {'done': _} => appL10n.peersWorkDone,
        {'ask': _} => appL10n.peersWorkAsk,
        {'drop': _} => appL10n.peersWorkDrop,
        {'take': _} => appL10n.peersWorkTake,
        {'add': _} => appL10n.peersWorkAdd,
        {'step': _} => appL10n.peersWorkStep,
        _ => appL10n.peersWorkLook,
      };
    }
    if (name.isEmpty) return appL10n.activityToolCall;
    return ToolGlyphs.labelFor(name);
  }

  bool get _readsShared => arg('from')?.startsWith('share/') ?? false;

  /// Another agent this call is about, as an address or a name.
  String? get peer => switch (name) {
    'peers_send' => arg('to'),
    // A shared conversation does not say whose it is.
    'peers_read' when !_readsShared => arg('from'),
    _ => null,
  };

  /// read / write / edit:详情里只列路径,不摊开参数。
  bool get isFileTool => const {'read', 'write', 'edit', 'read_image'}.contains(name);

  /// 文件类工具的路径。
  String? get path => arg('file_path') ?? arg('path');

  /// bash / pwsh 的完整命令。
  String? get command => isTerminal ? arg('command') : null;

  String? get _commandDescription {
    if (name != 'bash' && name != 'pwsh') return null;
    if (item.pendingApproval != null || item.status == ToolStatus.awaitingApproval) return null;
    final description = arg('description')?.trim();
    return description == null || description.isEmpty ? null : description;
  }

  /// 摘要是不是命令 / 路径 / 模式(用等宽)。
  bool get summaryIsCode => switch (name) {
    'bash' ||
    'pwsh' ||
    'read' ||
    'write' ||
    'edit' ||
    'read_image' ||
    'grep' ||
    'glob' ||
    'job_output' ||
    'job_kill' => true,
    _ => false,
  };

  /// 一行摘要(行内显示时由 Text 自己省略)。
  String get summary => _summary();

  /// Only a folded row may substitute prose for the command. Approval,
  /// live activity, the trajectory and expanded details name the command.
  String get foldedSummary => _summary(foldedDescription: _commandDescription);
  bool get foldedSummaryIsCode => summaryIsCode && _commandDescription == null;

  /// 插件工具的原生卡片,见 [toolCardParse]。
  /// Read through the parse cache each time: it starts over when the
  /// person's palette changes (a card that asked for `accent: "app"`).
  DshUiParse? get pluginView => toolCardParse(item);

  /// 生成的媒体,见 [toolMedia]。
  late final MediaMeta? media = toolMedia(item);

  late final List<QuestionReply> questionReplies = toolQuestionReplies(item);

  /// 原生卡片的标题:折叠行的摘要用它(卡片画不了或没写标题时为 null)。
  String? get pluginTitle => switch (pluginView) {
    DshUiParsed(:final view) => view.title,
    _ => null,
  };

  // Count the paths a patch operation header names, including a move's target.
  static final _patchHeader = RegExp(r'^\*\*\* (?:(?:Add|Update|Delete) File: |Move to: )(.+)$', multiLine: true);

  late final String _patchSummary = () {
    final paths = {for (final match in _patchHeader.allMatches(arg('input') ?? '')) match[1]!.trim()};
    return switch (paths.length) {
      0 => '',
      1 => pathBaseName(paths.single),
      _ => appL10n.botsFileCount(paths.length),
    };
  }();

  String _summary({String? foldedDescription}) {
    String oneLine(String s) {
      final trimmed = s.trimLeft();
      if (trimmed.isEmpty) return '';
      var end = trimmed.length;
      if (end > _maxSummaryInput) {
        end = _maxSummaryInput;
        if ((trimmed.codeUnitAt(end - 1) & 0xFC00) == 0xD800) end--;
      }
      final truncated = end < trimmed.length;
      final prefix = truncated ? trimmed.substring(0, end) : trimmed;
      final normalized = prefix.trimRight().replaceAll(_whitespace, ' ');
      return truncated ? '$normalized…' : normalized;
    }

    switch (canonicalName) {
      case 'run_code' when item.subcalls.isNotEmpty:
        return appL10n.chatTurnToolCalls(item.subcalls.length);
      case 'apply_patch':
        final description = oneLine(arg('description') ?? '');
        return description.isEmpty ? _patchSummary : description;
      case 'bash' || 'pwsh':
        return oneLine(foldedDescription ?? arg('command') ?? arg('description') ?? '');
      // present: `files: [{path, description?}]` (the declared deliverables).
      case 'present' when args?['files'] is List:
        return [
          for (final file in args!['files'] as List)
            if (file is Map && file['path'] is String) (file['path'] as String).split('/').last,
        ].join(appL10n.activityToolListSeparator);
      case 'read' || 'write' || 'edit' || 'read_image' || 'present':
        final p = path;
        return p == null ? '' : pathBaseName(p);
      case 'grep':
        final pattern = arg('pattern') ?? '';
        final where = arg('path');
        return where == null || where.isEmpty ? pattern : '$pattern · ${displayPath(where)}';
      case 'glob':
        return arg('pattern') ?? '';
      case 'web_fetch':
        return (arg('url') ?? '').replaceFirst(_httpScheme, '');
      case 'web_search':
        if (args?['queries'] case final List queries when queries.isNotEmpty) {
          return oneLine(queries.whereType<String>().join(appL10n.activityToolListSeparator));
        }
        return arg('query') ?? '';
      case 'todo_write':
        final todos = args?['todos'];
        return todos is List ? appL10n.commonItemCount(todos.length) : '';
      case 'job_output' || 'job_kill':
        return arg('job_id') ?? arg('id') ?? '';
      case 'ask_user_question':
        final questions = args?['questions'];
        if (questions is List && questions.isNotEmpty) {
          final first = questions.first;
          if (first is Map && first['question'] is String) {
            return oneLine(first['question'] as String);
          }
        }
        return '';
      case 'subagent' || 'send_message' || 'workflow' || 'ralph':
        return oneLine(arg('description') ?? arg('prompt') ?? '');
      case 'skill':
        return arg('name') ?? arg('skill') ?? '';
      case 'peers_send':
        return oneLine(arg('message') ?? '');
      case 'peers_read':
        return arg('from') == null || _readsShared ? '' : peerName(arg('from')!);
      case 'peers_later':
        return oneLine(arg('tell') ?? arg('message') ?? '');
      case 'peers' || 'peers_wait':
        return '';
      case 'peers_work':
        final titles = switch (args?['add']) {
          final List<Object?> list => [for (final task in list.whereType<Map<Object?, Object?>>()) ?task['title']],
          {'title': final Object title} => [title],
          _ => const <Object>[],
        };
        return headlineOf(arg('title') ?? arg('done') ?? arg('ask') ?? arg('drop') ?? titles.join(' · '));
      case 'hive_look':
        return _hiveLookSummary();
      case 'hive_start':
        return _hiveStartSummary(oneLine);
      case 'hive_say':
        return _hiveSaySummary(oneLine);
      case 'hive_answer':
        return _hiveAnswerSummary(oneLine);
      case 'hive_stop':
        return _jsonText(resultJson, 'title') ?? '';
      case 'hive_invite':
        return _hiveInviteSummary();
      case 'hive_kick':
        return _hiveKickSummary();
      case 'hive_member_config':
        return _hiveMemberConfigSummary();
      case 'hive_task':
        return _hiveTaskSummary(oneLine);
      case 'hive_delete':
        return _jsonText(resultJson, 'title') ?? '';
      case 'remember' || 'recall' || 'forget':
        return oneLine(arg('content') ?? arg('text') ?? arg('query') ?? arg('summary') ?? arg('topic') ?? '');
      case 'reminder':
        return oneLine(arg('title') ?? arg('text') ?? arg('message') ?? '');
      case 'map_open':
        return oneLine(arg('address') ?? arg('query') ?? arg('place') ?? arg('name') ?? arg('destination') ?? '');
      case 'photo_view':
        return oneLine(arg('question') ?? arg('query') ?? arg('label') ?? '');
      case final other when other.startsWith('photos_'):
        return oneLine(arg('query') ?? arg('label') ?? '');
    }
    // The attachment is the result. Its private Host path belongs in the
    // expanded arguments, not in the caption of an inline image.
    if (_sentImages) return oneLine(arg('description') ?? '');
    for (final key in const [
      'command',
      'file_path',
      'path',
      'pattern',
      'query',
      'url',
      'description',
      'prompt',
      'name',
    ]) {
      final value = arg(key);
      if (value != null && value.trim().isNotEmpty) return oneLine(value);
    }
    final map = args;
    if (map != null) {
      for (final value in map.values) {
        if (value is String && value.trim().isNotEmpty) return oneLine(value);
      }
    }
    return '';
  }

  static String? _jsonText(Map<String, Object?>? map, String key) {
    final value = map?[key];
    return value is String && value.trim().isNotEmpty ? value.trim() : null;
  }

  static Map<String, Object?>? _asMap(Object? value) => value is Map ? value.map((k, v) => MapEntry('$k', v)) : null;

  static String _shortModel(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    final slash = trimmed.lastIndexOf('/');
    return slash >= 0 && slash + 1 < trimmed.length ? trimmed.substring(slash + 1) : trimmed;
  }

  static String _folderTail(String path) =>
      path.split(RegExp(r'[/\\]')).where((part) => part.isNotEmpty).lastOrNull ?? path;

  static String _effortWord(String raw) => switch (raw.trim().toLowerCase()) {
    'off' || 'none' => appL10n.botsEffortOff,
    'minimal' => appL10n.botsEffortMinimal,
    'low' => appL10n.botsEffortLow,
    'medium' => appL10n.botsEffortMedium,
    'high' => appL10n.botsEffortHigh,
    'max' || 'xhigh' => appL10n.botsEffortMax,
    _ => raw.trim(),
  };

  static String _modeWord(String raw) => switch (raw.trim()) {
    'bypassPermissions' || 'full-access' || 'danger-full-access' || 'yolo' => appL10n.hiveModeBypass,
    'acceptEdits' || 'accept-edits' || 'auto' => appL10n.hiveModeAuto,
    'plan' => appL10n.hiveModePlan,
    'read-only' => appL10n.hiveModeReadOnly,
    _ => appL10n.hiveModeAsk,
  };

  static bool _isResetDefault(Object? value) =>
      value == null || (value is String && (value.trim().isEmpty || value.trim().toLowerCase() == 'default'));

  static String _memberDisplay(Object? raw) {
    if (raw is String && raw.trim().isNotEmpty) return raw.trim();
    final map = _asMap(raw);
    if (map == null) return '';
    final name = _jsonText(map, 'name') ?? _jsonText(map, 'agent') ?? '';
    if (name.isEmpty) return '';
    final model = _jsonText(map, 'model');
    final effort = _jsonText(map, 'effort');
    final extras = [if (model != null) _shortModel(model), if (effort != null) _effortWord(effort)];
    return extras.isEmpty ? name : '$name (${extras.join(' · ')})';
  }

  String _hiveLookSummary() {
    final title = _jsonText(resultJson, 'title');
    if (title != null) return title;
    final devices = resultJson?['devices'];
    final rooms = resultJson?['rooms'];
    if (devices is List || rooms is List) {
      final deviceCount = devices is List ? devices.length : 0;
      final roomCount = resultJson?['totalRooms'] is int
          ? resultJson!['totalRooms']! as int
          : (rooms is List ? rooms.length : 0);
      return appL10n.companionToolHiveLookCounts(deviceCount, roomCount);
    }
    return '';
  }

  String _hiveStartSummary(String Function(String) oneLine) {
    final title = _jsonText(resultJson, 'title') ?? _jsonText(args, 'title') ?? headlineOf(arg('job') ?? '');
    final rawMembers = resultJson?['members'] ?? resultJson?['agents'] ?? args?['members'] ?? args?['agents'];
    final names = <String>[
      if (rawMembers is List)
        for (final entry in rawMembers)
          if (_memberDisplay(entry) case final label when label.isNotEmpty) label,
    ];
    final cleanTitle = oneLine(title);
    if (cleanTitle.isNotEmpty && names.isNotEmpty) {
      final list = names.length > 3 ? '${names.take(3).join('、')}…' : names.join('、');
      return '$cleanTitle · $list';
    }
    if (cleanTitle.isNotEmpty) return cleanTitle;
    return names.join('、');
  }

  String _hiveSaySummary(String Function(String) oneLine) {
    final to = _jsonText(resultJson, 'to') ?? _jsonText(args, 'to');
    final text = oneLine(arg('text') ?? '');
    final title = _jsonText(resultJson, 'title');
    if (to != null && text.isNotEmpty) return '@$to $text';
    if (text.isNotEmpty) return title != null ? '$title · $text' : text;
    return title ?? '';
  }

  String _hiveAnswerSummary(String Function(String) oneLine) {
    final text = oneLine(arg('text') ?? '');
    final taskTitle = _jsonText(resultJson, 'taskTitle');
    if (taskTitle != null && text.isNotEmpty) return '$taskTitle · $text';
    if (text.isNotEmpty) return text;
    return taskTitle ?? _jsonText(resultJson, 'title') ?? '';
  }

  String _hiveInviteSummary() {
    final raw = resultJson?['added'] ?? args?['members'] ?? args?['agents'];
    final members = <String>[
      if (raw is List)
        for (final entry in raw)
          if (_memberDisplay(entry) case final label when label.isNotEmpty) label,
    ];
    final title = _jsonText(resultJson, 'title');
    final joined = members.join('、');
    if (title != null && joined.isNotEmpty) return '$title · $joined';
    return joined.isNotEmpty ? joined : (title ?? '');
  }

  String _hiveKickSummary() {
    final removed = _asMap(resultJson?['removed']);
    final member = _jsonText(removed, 'name') ?? _jsonText(resultJson, 'member') ?? _jsonText(args, 'member');
    final title = _jsonText(resultJson, 'title');
    return [?title, ?member].join(' · ');
  }

  String _hiveMemberConfigSummary() {
    final current = _asMap(resultJson?['current']);
    final member = _jsonText(resultJson, 'member') ?? _jsonText(current, 'name') ?? _jsonText(args, 'member');
    final changes = _asMap(resultJson?['changes']) ?? args;
    final parts = <String>[];
    if (changes != null) {
      if (changes.containsKey('name')) {
        final next = changes['name'];
        parts.add(_isResetDefault(next) ? appL10n.companionToolBadgeDefault : '$next'.trim());
      }
      if (changes.containsKey('model')) {
        final next = changes['model'];
        parts.add(_isResetDefault(next) ? appL10n.companionToolBadgeDefault : _shortModel('$next'));
      }
      if (changes.containsKey('effort')) {
        final next = changes['effort'];
        parts.add(_isResetDefault(next) ? appL10n.companionToolBadgeDefault : _effortWord('$next'));
      }
      if (changes.containsKey('cwd')) {
        final next = changes['cwd'];
        parts.add(_isResetDefault(next) ? appL10n.roomMemberCwdFollowRoom : _folderTail('$next'));
      }
      if (changes.containsKey('mode')) {
        final next = changes['mode'];
        parts.add(_isResetDefault(next) ? appL10n.companionToolBadgeDefault : _modeWord('$next'));
      }
      if (changes['reset'] == true || resultJson?['reset'] == true) {
        parts.add(appL10n.companionToolBadgeResetSession);
      }
    }
    if (member != null && parts.isNotEmpty) return '$member · ${parts.join(' · ')}';
    if (parts.isNotEmpty) return parts.join(' · ');
    return member ?? _jsonText(resultJson, 'title') ?? '';
  }

  String _hiveTaskSummary(String Function(String) oneLine) {
    final taskTitle = _jsonText(resultJson, 'taskTitle') ?? _jsonText(args, 'title') ?? '';
    final to = _jsonText(resultJson, 'to') ?? _jsonText(args, 'to');
    final roomTitle = _jsonText(resultJson, 'title');
    final cleanTask = oneLine(taskTitle);
    return [
      if (cleanTask.isNotEmpty) cleanTask,
      if (to != null) '→ $to',
      if (cleanTask.isEmpty && roomTitle != null) roomTitle,
    ].join(' · ');
  }

  /// 参数的可读形式(展开区"参数"一栏)。
  late final String prettyArguments = _pretty();

  String _pretty() {
    final map = args;
    if (map == null) return item.arguments;
    return const JsonEncoder.withIndent('  ').convert(map);
  }

  /// Durable image blocks are authoritative; never guess images from result text.
  late final List<ImageAttachment> images = item.status == ToolStatus.succeeded
      ? item.resultParts.whereType<ImagePart>().map((part) => part.attachment).toList(growable: false)
      : const [];

  /// Legacy path-only image reads use the Host file API, not the phone filesystem.
  String? get imagePath {
    if (item.status != ToolStatus.succeeded || item.hasAgentImages || images.isNotEmpty || name != 'read_image') {
      return null;
    }
    final meta = item.meta;
    return meta is Map && meta['path'] is String ? meta['path'] as String : path;
  }

  bool get hasImages => images.isNotEmpty || imagePath != null;

  bool get _sentImages => images.isNotEmpty && arg('action') == 'send';

  /// Its pictures show right beneath the row, open or not. Generated media and a plugin's own
  /// card already show theirs, and what a picture search turned up stays in its details.
  bool get hasInlineImagePreview =>
      hasImages && media == null && pluginView is! DshUiParsed && arg('action') != 'search';

  /// 结果文本(原样,含 ANSI)。
  String get resultText => item.resultText;

  /// What a phone tool on HarmonyOS's engine reported, in place of a bare success
  /// or failure: opening a page isn't the job done, and an unknown isn't a
  /// failure. Null for everything else (Android's phone tools answer in prose).
  late final DshPhoneResult? phoneResult = _phoneResult();

  DshPhoneResult? _phoneResult() {
    if (!name.startsWith('mcp__phone__') || isActive) return null;
    final text = item.resultText;
    final start = text.indexOf('{');
    if (start < 0) return null;
    try {
      return DshPhoneResult.fromJson(jsonDecode(text.substring(start)));
    } catch (_) {
      return null;
    }
  }

  /// 失败原因(结果文本优先,其次 failure.reason)。
  String? get failureText {
    if (item.status != ToolStatus.failed) return null;
    final text = item.resultText.trim();
    if (text.isNotEmpty) return text;
    return item.failure?.reason ?? item.failure?.code;
  }

  // ---------------------------------------------------------------------------
  // 结构化结果:edit / write 的 diff、read 的行号窗口

  /// edit / write / apply_patch 的行级 diff;没有可用信息时为 null。
  late final List<DiffLine>? diff = _diff();

  /// 这次修改的各处 old → new 文本块(按文件顺序),来自结果 meta 里 DSH
  /// 算好的 hunk。null = 没有可用信息。
  late final List<({String? oldText, String newText})>? changeBlocks = _changeBlocks();

  List<({String? oldText, String newText})>? _changeBlocks() {
    final fromMeta = _metaDiffs(item.meta);
    if (fromMeta.isEmpty) return null;
    return [for (final d in fromMeta) (oldText: d.oldText, newText: d.newText)];
  }

  /// This call's files, grouped by path. The only entry points are the result's
  /// `meta.diffs` and explicit creation (write operation=create, apply_patch
  /// Add File); a missing meta means no change card.
  late final List<ToolFileEntry> fileEntries = _fileEntries();

  List<ToolFileEntry> _fileEntries() {
    final diffs = _metaDiffs(item.meta);
    if (name == 'apply_patch') return _applyPatchEntries(diffs);
    final meta = item.meta;
    final created = name == 'write' && meta is Map && meta['operation'] == 'create';
    // External agents' multi-file patches arrive as `edit` calls; the paths
    // they added live beside the diffs because their result has no Add header.
    final createdPaths = meta is Map && meta['createdPaths'] is List
        ? {
            for (final p in meta['createdPaths'] as List)
              if (p is String) p,
          }
        : const <String>{};
    final filePath = path;
    if (diffs.isEmpty) {
      if (created && filePath != null) return [ToolFileEntry(path: filePath, created: true)];
      return const [];
    }
    final order = <String>[];
    final blocks = <String, List<({String? oldText, String newText})>>{};
    for (final d in diffs) {
      final list = blocks.putIfAbsent(d.path, () {
        order.add(d.path);
        return [];
      });
      list.add((oldText: d.oldText, newText: d.newText));
    }
    if (created && filePath != null && !blocks.containsKey(filePath)) order.add(filePath);
    return [
      for (final p in order)
        ToolFileEntry(
          path: p,
          blocks: blocks[p] ?? const [],
          created: (created && p == filePath) || createdPaths.contains(p),
        ),
    ];
  }

  List<ToolFileEntry> _applyPatchEntries(List<({String path, String? oldText, String newText})> diffs) {
    final stopped = item.meta is Map && (item.meta as Map)['stopped'] == true;
    final blocksByPath = <String, List<({String? oldText, String newText})>>{};
    for (final d in diffs) {
      blocksByPath.putIfAbsent(d.path, () => []).add((oldText: d.oldText, newText: d.newText));
    }
    final entries = <ToolFileEntry>[];
    final order = <String>[];
    final created = <String>{};
    final deleted = <String>{};
    final texts = <String, String>{};
    final renamedFrom = <String, String>{};
    for (final op in _patchOps(arg('input') ?? '')) {
      switch (op.kind) {
        case 'add':
          // A stopped patch's Add is only known to have run when its own diff is
          // there; without one, do not claim the file was created.
          if (stopped && !blocksByPath.containsKey(op.path)) break;
          order.add(op.path);
          created.add(op.path);
          if (op.text != null) texts[op.path] = op.text!;
        case 'update':
          final confirmed = blocksByPath.containsKey(op.path);
          if (confirmed) order.add(op.path);
          // The target never appears in meta.diffs; the source's applied diff
          // is what confirms the move. A stopped patch may still have applied
          // this update, so do not drop a move whose source is confirmed; an
          // unconfirmed Add stays out.
          if (op.moveTo != null && confirmed) {
            deleted.add(op.path);
            order.add(op.moveTo!);
            renamedFrom[op.moveTo!] = op.path;
          }
        case 'delete':
          if (blocksByPath.containsKey(op.path)) {
            order.add(op.path);
            deleted.add(op.path);
          }
      }
    }
    for (final d in diffs) {
      if (!order.contains(d.path)) order.add(d.path);
    }
    final seen = <String>{};
    for (final p in order) {
      if (!seen.add(p)) continue;
      entries.add(
        ToolFileEntry(
          path: p,
          blocks: blocksByPath[p] ?? const [],
          created: created.contains(p),
          deleted: deleted.contains(p),
          renamedFrom: renamedFrom[p],
          newFileText: texts[p],
        ),
      );
    }
    return entries;
  }

  /// [changeBlocks] 每一块的行级 diff,只算一次(详情和本轮改动共用)。
  /// 纯插入时 DSH 写的 `oldText` 是 null。
  late final List<List<DiffLine>>? blockDiffs = changeBlocks == null
      ? null
      : [for (final block in changeBlocks!) computeLineDiff(block.oldText ?? '', block.newText)];

  List<DiffLine>? _diff() {
    final blocks = blockDiffs;
    if (blocks != null && blocks.isNotEmpty) return _merge(blocks);
    if (looksLikeUnifiedDiff(item.resultText)) {
      return parseUnifiedDiff(item.resultText);
    }
    return null;
  }

  static List<DiffLine> _merge(List<List<DiffLine>> blocks) {
    if (blocks.length == 1) return blocks.single;
    return [
      for (var i = 0; i < blocks.length; i++) ...[
        DiffLine(DiffLineKind.hunk, appL10n.activityDiffBlockMarker(i + 1, blocks.length)),
        ...blocks[i],
      ],
    ];
  }

  static List<({String path, String? oldText, String newText})> _metaDiffs(Object? meta) {
    if (meta is! Map) return const [];
    final diffs = meta['diffs'];
    if (diffs is! List) return const [];
    final out = <({String path, String? oldText, String newText})>[];
    for (final d in diffs) {
      if (d is! Map) continue;
      final path = d['path'];
      final newText = d['newText'];
      if (path is! String || path.trim().isEmpty || newText is! String) continue;
      final oldText = d['oldText'];
      out.add((path: path, oldText: oldText is String ? oldText : null, newText: newText));
    }
    return out;
  }

  /// 新写入文件的内容(write 新建)。
  String? get writtenContent => name == 'write' ? arg('content') : null;

  late final ({int added, int removed})? diffCounts = _counts();

  ({int added, int removed})? _counts() {
    if (item.status != ToolStatus.succeeded) return null;
    final lines = diff;
    if (lines != null) return diffStats(lines);
    final content = writtenContent;
    if (content != null && content.isNotEmpty) {
      return (added: '\n'.allMatches(content.trimRight()).length + 1, removed: 0);
    }
    return null;
  }

  /// read 的行号窗口:优先 meta,退回解析结果文本里的 `N: text` 行。
  late final ({String code, int firstLine, String? language})? readWindow = readFresh();

  /// 同 [readWindow],但每次现拼、不留在视图上:改动摘要只借用一次,
  /// 别让全局缓存里的视图常驻整窗正文。
  ({String code, int firstLine, String? language})? readFresh() {
    if (name != 'read' || item.status != ToolStatus.succeeded) return null;
    final meta = item.meta;
    final p = path;
    String? language = p == null ? null : languageForPath(p);
    if (meta is Map && meta['lines'] is List) {
      final lines = <String>[];
      int? first;
      for (final line in meta['lines'] as List) {
        if (line is! Map) continue;
        final number = line['number'];
        final text = line['text'];
        if (number is! int || text is! String) continue;
        first ??= number;
        lines.add(text);
      }
      if (meta['lang'] is String) language ??= meta['lang'] as String;
      if (first != null) {
        return (code: lines.join('\n'), firstLine: first, language: language);
      }
    }
    final lines = <String>[];
    int? first;
    for (final raw in item.resultText.split('\n')) {
      final m = _numberedLine.firstMatch(raw);
      if (m == null) {
        if (first != null) break;
        continue;
      }
      first ??= int.parse(m.group(1)!);
      lines.add(m.group(2)!);
    }
    if (first == null) return null;
    return (code: lines.join('\n'), firstLine: first, language: language);
  }
}

/// 工作区内的路径去掉工作区前缀,其余原样。
String displayPath(String path) {
  final prefix = '$localWorkspaceDir/';
  if (path.startsWith(prefix)) return path.substring(prefix.length);
  if (path == localWorkspaceDir) return '.';
  return path;
}

/// How a [DshPhoneResult] reads in the chat: a word for the row's end, a sentence
/// for its details, and whether it deserves the row's failure red.
extension PhoneResultText on DshPhoneResult {
  bool get _unsupported => code == 'unsupported';

  /// Unknown and unsupported aren't faults of the call, and a stop was asked for.
  bool get isFault => switch (status) {
    DshPhoneStatus.failed => !_unsupported,
    DshPhoneStatus.timedOut => true,
    _ => false,
  };

  String get word => switch (status) {
    DshPhoneStatus.succeeded when evidence == DshPhoneEvidence.openedUi => appL10n.systemActionsOpenedUi,
    DshPhoneStatus.succeeded when evidence == DshPhoneEvidence.userConfirmed => appL10n.phoneDecisionContinued,
    DshPhoneStatus.succeeded when effect == DshPhoneEffect.reminderScheduled => appL10n.harmonyReminderSet,
    DshPhoneStatus.succeeded => appL10n.phoneDecisionDone,
    DshPhoneStatus.unknown => appL10n.systemActionsResultUnknown,
    DshPhoneStatus.cancelled => appL10n.commonStopped,
    DshPhoneStatus.timedOut => appL10n.phoneDecisionTimeout,
    DshPhoneStatus.failed when _unsupported => appL10n.systemActionsNotSupported,
    DshPhoneStatus.failed => appL10n.systemActionsNotRun,
  };

  String get sentence => switch (status) {
    DshPhoneStatus.succeeded => switch (effect) {
      DshPhoneEffect.openedUi => appL10n.systemActionsResultOpened,
      DshPhoneEffect.notificationPublished => appL10n.systemActionsResultNotified,
      DshPhoneEffect.clipboardWritten => appL10n.systemActionsResultClipboard,
      DshPhoneEffect.reminderScheduled => appL10n.systemActionsResultReminder,
      DshPhoneEffect.none => appL10n.systemActionsResultContinued,
    },
    DshPhoneStatus.unknown => appL10n.systemActionsResultUnknownDetail,
    DshPhoneStatus.cancelled => appL10n.systemActionsResultStopped,
    DshPhoneStatus.timedOut => appL10n.systemActionsResultTimeout,
    DshPhoneStatus.failed => switch (code) {
      'unsupported' => appL10n.systemActionsResultUnsupported,
      'not_foreground' => appL10n.systemActionsResultOffScreen,
      'native_unavailable' || 'owner_retired' || 'closed' => appL10n.systemActionsResultUnavailable,
      'reminder_refused' when !AppLocale.isChinese => appL10n.harmonyReminderRefused,
      // The native side's own reason says which part of it; it only has Chinese.
      _ => !AppLocale.isChinese ? appL10n.systemActionsResultNotRun : message,
    },
  };
}
