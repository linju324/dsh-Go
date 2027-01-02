// SPDX-FileCopyrightText: 2026 CikeSeven
// SPDX-License-Identifier: MIT
// See THIRD_PARTY_NOTICES.md.

import 'dart:async';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../remote/agent_engine_bar.dart';
import '../web/web_view_page.dart';
import '../../feel/feel.dart';
import '../../l10n/l10n.dart';
import '../../links/launcher_entries.dart' show RecentShortcut;
import '../../plugins/native/native_model.dart' show NativeAction;
import '../../plugins/native/native_state.dart' show nativePluginTitleProvider, nativeSessionActionsProvider;
import '../../performance/refresh_rate.dart';
import '../../runtime/runtime_bridge.dart';
import '../../runtime/runtime_state.dart';
import '../../runtime/local_footprint.dart';
import '../../state/agent_backend_state.dart';
import '../../state/android_features.dart' show operatingSystemProvider;
import '../../state/bots_state.dart';
import '../../state/connection_state.dart';
import '../../state/engine_error_text.dart';
import '../../state/engine_control.dart';
import '../../state/hosts_state.dart';
import '../../state/notify_state.dart' show notifyPrefsProvider, resultMuteKey;
import '../../state/drawer_view_state.dart';
import '../../state/quick_panel_state.dart';
import '../../state/session_attention_state.dart';
import '../../state/session_deletion_state.dart';
import '../../state/session_list_refresh.dart';
import '../../state/sessions_state.dart';
import '../../state/slim_mode_state.dart';
import '../../state/read_list_cache.dart';
import '../../state/read_list_identity.dart';
import '../../state/workspaces_state.dart';
import '../../ui_config/ui_config_model.dart';
import '../../ui_config/ui_config_state.dart';
import '../bots/bots_page.dart' show BotsPage, UnreadBadge, showBotShortcuts;
import '../chat/media/media_format.dart' show chatTitleShown;
import '../companion/companion_drawer_row.dart';
import '../companion/companion_page.dart';
import '../common/app_sheet.dart';
import '../common/empty_view.dart';
import '../common/pressable.dart';
import '../common/scroll_edge_fade.dart';
import '../common/smooth_size.dart';
import '../common/read_list_status.dart';
import '../common/status_dot.dart';
import '../engine/engine_status.dart' show engineStartingDetail;
import '../engine/file_sharing_actions.dart';
import '../engine/root_maintenance_banner.dart';
import '../onboarding/local_install.dart';
import '../modes/mode_switch.dart';
import '../plugins/native/native_drawer_seams.dart' show NativeDrawerShortcuts;
import '../plugins/native/native_taps.dart' show nativeControlKey, nativeWorkOfProvider, runNativeAction;
import '../remote/host_status.dart';
import '../remote/host_switcher.dart' show showHostSheet;
import '../remote/network_details_sheet.dart' show showRemoteNetworkDetails;
import '../safe_mode/engine_failure_card.dart';
import '../safe_mode/safe_mode_banner.dart';
import '../settings/appearance/icon_shortcut_sheet.dart' show showIconShortcutSheet;
import '../settings/settings_widgets.dart' show SettingsTile;
import '../share/share_entry.dart';
import '../theme/app_icons.dart';
import '../theme/theme.dart';
import '../workspace/text_prompt.dart';
import '../workspace/workspace_switcher.dart';
import '../workspace/workspaces_page.dart';
import 'adaptive/adaptive_layout.dart' show WindowClass;
import 'account_notice_card.dart';
import 'auto_resume_banner.dart';
import 'drawer_top_line.dart';
import 'drawer/agent_session_list.dart';
import 'drawer/drawer_actions.dart';
import 'drawer/drawer_destination.dart';
import 'drawer/archive_notice.dart';
import 'drawer/drawer_filter_bar.dart';
import 'drawer/drawer_list.dart';
import 'drawer/session_swipe.dart';
import 'drawer/remote_attention.dart';
import 'drawer/selection_bars.dart';
import 'drawer/session_deletion.dart';
import 'session_search_page.dart';

export '../../state/drawer_view_state.dart' show SessionDay, sessionDayOf;
export 'drawer/drawer_destination.dart';
export 'drawer/session_tile.dart' show SessionTile;

/// Display title for a session: DSH's generated title (a generation
/// request's header left out), else a neutral fallback.
String sessionTitle(SessionSummary s) {
  final t = s.title?.trim();
  return t == null || t.isEmpty ? appL10n.commonUntitledChat : chatTitleShown(t);
}

/// The soft fill behind the current conversation (drawer and search).
Color sessionSelectionColor(BuildContext context) {
  final scheme = Theme.of(context).colorScheme;
  return scheme.primary.withValues(alpha: scheme.brightness == Brightness.dark ? 0.18 : 0.09);
}

/// The sessions drawer: brand and "新对话" on top, search, the workspace
/// switcher with the list's options, the status filters, the active host's
/// conversations (pinned, folders, then by day), and an identity bar at the
/// bottom (the host, 网页版, 设置). In multi-select the brand row and the
/// identity bar give way to the selection header and its action bar.
class SessionsDrawer extends ConsumerWidget {
  const SessionsDrawer({
    super.key,
    required this.onClose,
    required this.onOpen,
    this.now,
    this.identityBarHeight,
    this.drawerMotion,
  });

  final VoidCallback onClose;
  final ValueChanged<DrawerDestination> onOpen;

  /// Clock override for grouping (tests).
  final DateTime? now;

  /// Told the height of the identity bar (and of the action bar over it in
  /// multi-select) once it is laid out: the pulled-over drawer's notices
  /// stand above it.
  final ValueNotifier<double>? identityBarHeight;

  /// The pulled-over drawer's 0 → 1 animation (null for the persistent
  /// sidebar). While it moves, the panel drops its backdrop blur: a moving
  /// glass surface re-samples the whole chat behind it every frame, which is
  /// the expensive part on mid-range GPUs.
  final Animation<double>? drawerMotion;

  /// Where the content sits in from either edge: the search bar, the rows'
  /// highlights and the identity bar's keys.
  static const contentEdge = 10.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void newChat() {
      if (ref.read(activeAgentBackendProvider) != null) {
        unawaited(ref.read(agentChatProvider.notifier).newChat());
      } else {
        ref.read(currentSessionProvider.notifier).select(null);
      }
      onClose();
    }

    void manageWorkspaces() {
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const WorkspacesPage()));
      // Close once the page covers us, so "back" lands on the chat.
      Future<void>.delayed(AppMotion.slow, onClose);
    }

    Future<void> openRipple() async {
      // Close the drawer as the page opens: a delayed close lets a quick back
      // gesture reveal the drawer's close animation underneath.
      onClose();
      DshConnection? session;
      try {
        session = ref.read(activeConnectionProvider).value?.client.connection;
      } on Object {
        session = null;
      }
      var gateway = session?.gatewayCookie;
      if (session != null && gateway == null) {
        await session.checkHealth();
        gateway = session.gatewayCookie;
      }
      if (!context.mounted) return;
      final uri = Uri.parse(IdentityBar.rippleUrl);
      final cookie = gateway;
      if (cookie != null) {
        unawaited(
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => WebViewPage(
                url: uri,
                title: '涟漪',
                subtitle: '192.168.1.102:3091',
                allowOpenExternal: true,
                chromeless: true,
                directCookie: DshCookie(name: 'dsh_gw', value: cookie.value, authority: cookie.authority),
              ),
            ),
          ),
        );
        return;
      }
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication).catchError((_) => false);
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('打不开涟漪')));
      }
    }

    final selecting =
        ref.watch(drawerSelectionProvider.select((s) => s != null)) && ref.watch(drawerScopeProvider)?.readOnly != true;
    // The drawer stays mounted with the shell: it keeps the unread record
    // following what the person opens and leaves.
    ref.listen(drawerSeenProvider, (_, _) {});
    final quick = AppMotion.of(context, AppMotion.quick);
    // A phone on its side: the top of the drawer (brand, search, filters)
    // would leave room for two conversations, so it scrolls away with them.
    final short = MediaQuery.sizeOf(context).height < WindowClass.compactHeight;
    // What WorkspaceSwitcher shows anything for: the host's workspaces, or a
    // read-only list it is keeping on screen meanwhile.
    final switcher =
        ref.watch(workspacesProvider.select((s) => s.ready)) ||
        hasAgentFolders(ref) ||
        ref.watch(drawerScopeProvider)?.readOnly == true;
    // 精简模式: her row goes with her room, and 模式 with the last mode besides 工作
    // (网页界面 is still in 设置 › 界面).
    final companion =
        ref.watch(slimModeProvider.select((s) => s.shows(SlimFeature.companion))) &&
        !ref.watch(uiHiddenProvider(UiHideItem.companionRow));
    final modes = ref.watch(slimModeProvider.select((s) => s.modes.length > 1));
    final top = <Widget>[
      AnimatedSwitcher(
        duration: quick,
        child: selecting
            ? DrawerSelectionHeader(key: const ValueKey('selecting'), now: now)
            : Padding(
                key: const ValueKey('brand'),
                // The lockup lines up with the rows' text (20); the
                // button's edge with the search bar's and the rows'
                // edges (10).
                padding: const EdgeInsets.fromLTRB(20, 14, 10, 10),
                child: LayoutBuilder(
                  builder: (context, box) => Row(
                    children: [
                      // On a narrow drawer with large text the lockup gives
                      // way a little rather than the keys.
                      const Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: FittedBox(fit: BoxFit.scaleDown, child: DrawerTopLine()),
                        ),
                      ),
                      // 模式 (网页界面 is in it), quietly: the one solid element stays 新对话.
                      if (modes) ...[const ModeKey(), const SizedBox(width: 8)],
                      // When even the lockup's room is not enough, 新对话
                      // keeps its glyph and lets its words go.
                      NewChatButton(
                        onTap: newChat,
                        compact: NewChatButton.widthOf(context) > box.maxWidth - (modes ? 36 + 8 : 0),
                      ),
                    ],
                  ),
                ),
              ),
      ),
      SafeModeBanner(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
        onDetails: () => onOpen(DrawerDestination.engine),
      ),
      RootMaintenanceBanner(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
        onDetails: () => onOpen(DrawerDestination.engine),
      ),
      AutoResumeBanner(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
        onOpen: (id) {
          ref.read(currentSessionProvider.notifier).select(id);
          onClose();
        },
      ),
      AccountNoticeCard(padding: const EdgeInsets.fromLTRB(10, 0, 10, 8), onLeave: onClose),
      SessionSearchBar(
        onClose: onClose,
        trailing: switcher ? null : _ViewOptionsKey(onClose: onClose, besideSearch: true),
      ),
      // Whose conversations the list below is.
      AgentEngineBar(onLeave: onClose),
      if (!selecting) RemoteAttentionRow(onClose: onClose),
      if (companion)
        CompanionDrawerRow(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const CompanionPage(sections: true)));
            // Close once the page covers us, so "back" lands on the chat.
            Future<void>.delayed(AppMotion.slow, onClose);
          },
        ),
      if (!selecting) NativeDrawerShortcuts(onClose: onClose),
      // The workspace switcher (once the host's workspace list has
      // arrived) and the list's options, then the status filters. With no
      // switcher the options sit beside the search bar instead of alone on an
      // empty row.
      if (switcher)
        SmoothSize(
          duration: AppMotion.of(context, AppMotion.standard),
          curve: AppMotion.std,
          alignment: Alignment.topCenter,
          child: Row(
            children: [
              Expanded(
                child: WorkspaceSwitcher(onManage: manageWorkspaces, onChatShown: onClose),
              ),
              _ViewOptionsKey(onClose: onClose),
            ],
          ),
        ),
      if (ref.watch(activeAgentBackendProvider) == null)
        SmoothSize(
          duration: AppMotion.of(context, AppMotion.standard),
          curve: AppMotion.std,
          alignment: Alignment.topCenter,
          child: const DrawerFilterBar(),
        ),
    ];
    final list = ScrollEdgeFade(
      child: DrawerSessionList(onClose: onClose, now: now),
    );

    const radius = BorderRadius.only(topRight: Radius.circular(AppShape.xl), bottomRight: Radius.circular(AppShape.xl));
    final content = Material(
      type: MaterialType.transparency,
      child: SafeArea(
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (short)
              Expanded(
                child: NestedScrollView(
                  headerSliverBuilder: (context, _) => [
                    SliverToBoxAdapter(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: top),
                    ),
                  ],
                  body: list,
                ),
              )
            else ...[
              ...top,
              Expanded(child: list),
            ],
            // The action bar lies exactly over the identity bar, which
            // keeps its size while hidden: same height at any text size.
            _ReportHeight(
              height: identityBarHeight,
              child: Stack(
                children: [
                  AnimatedOpacity(
                    opacity: selecting ? 0 : 1,
                    duration: quick,
                    child: IgnorePointer(
                      ignoring: selecting,
                      child: ExcludeSemantics(
                        excluding: selecting,
                        child: IdentityBar(
                          onHost: () => showHostSheet(context, onManage: () => onOpen(DrawerDestination.remote)),
                          onLocalDetails: () => onOpen(DrawerDestination.engine),
                          onFeatures: () => onOpen(DrawerDestination.features),
                          onSettings: () => onOpen(DrawerDestination.settings),
                          onRipple: () => unawaited(openRipple()),
                          onSettingsHold: () => onOpen(DrawerDestination.settingsSearch),
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: AnimatedSwitcher(
                      duration: quick,
                      child: selecting ? SelectionActionBar.forDrawer(context, ref) : const SizedBox.shrink(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final motion = drawerMotion;
    if (motion == null) {
      return GlassSurface(tier: GlassTier.sheet, borderRadius: radius, child: content);
    }
    return SlidingGlass(motion: motion, tier: GlassTier.sheet, borderRadius: radius, child: content);
  }
}

/// Tells [height] the child's height after each layout that changes it (on
/// the next frame: nothing above is rebuilt while laying out).
class _ReportHeight extends SingleChildRenderObjectWidget {
  const _ReportHeight({required this.height, required super.child});

  final ValueNotifier<double>? height;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderReportHeight(height);

  @override
  void updateRenderObject(BuildContext context, _RenderReportHeight renderObject) => renderObject.height = height;
}

class _RenderReportHeight extends RenderProxyBox {
  _RenderReportHeight(this.height);

  ValueNotifier<double>? height;

  @override
  void performLayout() {
    super.performLayout();
    final target = height;
    final value = size.height;
    if (target == null || target.value == value) return;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (attached && identical(height, target)) target.value = value;
    });
  }
}

/// "新对话": the drawer's one solid primary element, a 36dp pill.
class NewChatButton extends StatelessWidget {
  const NewChatButton({super.key, required this.onTap, this.compact = false});

  final VoidCallback onTap;

  /// Only the glyph, in a 36dp circle: for a row too narrow for the words.
  final bool compact;

  /// How wide the pill with its words is, in [context]'s text size.
  static double widthOf(BuildContext context) {
    final label = TextPainter(
      text: TextSpan(text: context.l10n.commonNewChat, style: Theme.of(context).textTheme.labelLarge),
      textScaler: MediaQuery.textScalerOf(context),
      textDirection: Directionality.of(context),
      maxLines: 1,
    )..layout();
    final width = 12 + 20 + 4 + label.width + 15;
    label.dispose();
    return width;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Semantics(
      button: true,
      label: l10n.commonNewChat,
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        child: Material(
          color: scheme.primary,
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 36, minWidth: 36),
              child: compact
                  ? Center(
                      widthFactor: 1,
                      heightFactor: 1,
                      child: Icon(AppIcons.newChat, size: 20, color: scheme.onPrimary),
                    )
                  : Padding(
                      // The glyph carries ~3dp of its own air on the left: 12 + 3
                      // reads as the 15 on the right.
                      padding: const EdgeInsets.fromLTRB(12, 0, 15, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(AppIcons.newChat, size: 20, color: scheme.onPrimary),
                          const SizedBox(width: 4),
                          Text(
                            l10n.commonNewChat,
                            style: theme.textTheme.labelLarge?.copyWith(color: scheme.onPrimary),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 「对话列表」 options at the end of the workspace row, its circle on the 10
/// line; only while there are conversations to organise.
class _ViewOptionsKey extends ConsumerWidget {
  const _ViewOptionsKey({required this.onClose, this.besideSearch = false});

  final VoidCallback onClose;

  /// Inside the search bar's row, whose padding already ends on the 10 line.
  final bool besideSearch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(activeAgentBackendProvider) != null) return const SizedBox.shrink();
    final scope = ref.watch(drawerScopeProvider);
    final filtered = ref.watch(drawerFilterProvider) != DrawerFilter.all;
    ref.watch(sessionsProvider);
    late final hasArchived = ref.read(sessionsProvider.notifier).archivedSessions.isNotEmpty;
    if (scope == null || (scope.sessions.isEmpty && !filtered && !hasArchived)) return const SizedBox.shrink();
    return Padding(
      padding: besideSearch ? const EdgeInsets.only(left: 6) : const EdgeInsets.only(right: 10),
      child: DrawerViewButton(onTap: () => openDrawerViewOptions(context, ref, onClose: onClose)),
    );
  }
}

/// The active host's conversations as the drawer lists them (also the desktop sidebar's).
class DrawerSessionList extends ConsumerWidget {
  const DrawerSessionList({super.key, required this.onClose, this.onProjectChat, this.now});

  final VoidCallback? onProjectChat;

  final VoidCallback onClose;
  final DateTime? now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (ref.watch(activeAgentBackendProvider) != null) {
      return AgentSessionDrawerList(onClose: onClose, onProjectChat: onProjectChat);
    }
    ref.watch(drawerWorkspaceFilingProvider);
    // During a reconnect, allSessions may still hold the previous host's
    // roster. Only a current response can remove folder members and pins.
    ref.listen(sessionsProvider, (_, next) {
      if (!next.hasValue || next.isLoading || next.hasError) return;
      final client = ref.read(readListLiveConnectionProvider)?.client;
      final identity = ref.read(readListIdentityProvider);
      if (!ref.read(readListCacheProvider).current(next.requireValue, identity, client)) return;
      final known = {for (final s in ref.read(sessionsProvider.notifier).allSessions) s.sessionId};
      if (known.isNotEmpty) unawaited(ref.read(drawerViewProvider.notifier).forgetMissing(known));
    });

    final sessions = ref.watch(sessionsProvider);
    if (TickerMode.valuesOf(context).enabled && ModalRoute.isCurrentOf(context) != false) {
      ref.watch(sessionListRefreshProvider(SessionArchiveFilter.active));
    }
    final identity = ref.watch(readListIdentityProvider);
    final workspace = ref.watch(workspacePrefsProvider.select((p) => p.byProject))
        ? null
        : ref.watch(selectedWorkspaceProvider);
    // Null while loading, or while a selected workspace's members haven't
    // arrived (rather than flash every conversation).
    final scope = ref.watch(drawerScopeProvider);
    if (scope == null) {
      // A computer whose DSH does not run has no conversations to list: that is no failure.
      if (ref.watch(activeConnectionProvider.select((c) => c.value?.hasDsh == false))) {
        return _Centered(child: EmptyView(compact: true, title: l10n.computerNoChatsYet));
      }
      final liveConn = ref.watch(readListLiveConnectionProvider);
      if (liveConn == null && !sessions.isLoading) return const _EmptyState();
      if (sessions.hasError) {
        return _Centered(
          child: EmptyView(
            compact: true,
            icon: AppIcons.offline,
            title: l10n.shellChatsLoadFailed,
            message: engineErrorReason(sessions.error!),
            actionLabel: l10n.commonRetry,
            onAction: () => ref.read(sessionsProvider.notifier).refresh(),
          ),
        );
      }
      if (liveConn != null && liveConn.hasDsh && !sessions.isLoading && sessions.hasValue) {
        final prefs = ref.watch(workspacePrefsProvider);
        final registry = ref.watch(workspacesProvider);
        final cache = ref.read(readListCacheProvider);
        final registryCurrent = cache.current(registry, identity, liveConn.client);
        final staleWorkspace =
            prefs.loaded &&
            prefs.filterId != null &&
            (registry.status == WorkspacesStatus.failed || (registryCurrent && registry.ready && workspace == null));
        if (staleWorkspace) {
          final staleId = prefs.filterId;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted) return;
            if (ref.read(workspacePrefsProvider).filterId == staleId) {
              unawaited(ref.read(workspacePrefsProvider.notifier).select(null));
            }
          });
        }
        // Once the live host confirms zero conversations, settle directly to the
        // empty state: there are no rows that could flash across workspace filters.
        if (sessions.value!.isEmpty && cache.current(sessions.value!, identity, liveConn.client)) {
          return const _EmptyState();
        }
      }
      return const _SkeletonList();
    }
    // DS Bot's conversations (its Bots' chats, groups, members' sessions)
    // fold into one row that opens the Bot pages.
    final botReady = ref.watch(dsBotProvider.select((s) => s.ready));
    final showBots = scope.bots.isNotEmpty || (workspace == null && botReady);
    if (scope.sessions.isEmpty &&
        !showBots &&
        ref.watch(drawerViewProvider).folders.isEmpty &&
        ref.watch(drawerProjectsProvider).isEmpty) {
      if (scope.readOnly) return _Centered(child: Text(readListStatusText(scope.status)));
      return workspace == null ? const _EmptyState() : const _WorkspaceEmptyState();
    }
    void act(SessionSummary s, [SessionSwipeAction? quick]) {
      final current = ref.read(drawerScopeProvider);
      if (ref.read(readListIdentityProvider) == identity &&
          current?.readOnly == false &&
          current!.sessions.any((row) => identical(row, s))) {
        unawaited(_showActions(context, ref, s, quick));
      }
    }

    return DrawerConversationList(
      now: now,
      onNewChat: onClose,
      onProjectChat: onProjectChat,
      readOnly: scope.readOnly,
      leading: showBots
          ? DsBotDrawerRow(
              running: scope.bots.any((s) => s.running),
              onLongPress: () => unawaited(showBotShortcuts(context, ref, onClose)),
              onTap: () {
                Navigator.of(context).push(BotsPage.route());
                // Close once the page covers us, so "back" lands on the chat.
                Future<void>.delayed(AppMotion.slow, onClose);
              },
            )
          : null,
      onOpen: (id) {
        if (ref.read(readListIdentityProvider) != identity ||
            ref.read(drawerScopeProvider)?.sessions.any((s) => s.sessionId == id) != true) {
          return;
        }
        ref.read(currentSessionProvider.notifier).select(id);
        onClose();
      },
      onLongPress: act,
      onSwipe: act,
    );
  }

  Future<void> _showActions(BuildContext context, WidgetRef ref, SessionSummary s, SessionSwipeAction? quick) async {
    // Consent belongs to the host/generation present before the action sheet.
    final owner = captureSessionDeletionOwner(ref);
    try {
      await _showOwnedActions(context, ref, s, owner, quick);
    } finally {
      owner?.close();
    }
  }

  Future<void> _showOwnedActions(
    BuildContext context,
    WidgetRef ref,
    SessionSummary s,
    SessionDeletionOwner? deletionOwner,
    SessionSwipeAction? quick,
  ) async {
    final title = sessionTitle(s);
    final workspaces = ref.read(workspacesProvider);
    final organization = ref.read(drawerOrganizationProvider);
    final pinned = organization.isPinned(s.sessionId);
    final pins = <String>[];
    if (pinned && quick == null) {
      for (final block in ref.read(drawerBlocksProvider(now)) ?? const <DrawerBlock>[]) {
        if (block is FilteredBlock || !block.items.contains(s)) continue;
        for (final row in block.items) {
          if (!organization.isPinned(row.sessionId)) break;
          pins.add(organization.groupId(row.sessionId));
        }
        break;
      }
    }
    final pinIndex = pins.indexOf(organization.groupId(s.sessionId));
    final inFolder = organization.folderIdFor(s.sessionId) != null;
    final pictureShortcut = ref.read(operatingSystemProvider) == 'android';
    final muteKey = deletionOwner == null
        ? null
        : resultMuteKey(deletionOwner.host, s.sessionId, sshTarget: deletionOwner.drafts.sshTarget);
    Future<Object?> choose() => showAppSheet<Object>(
      context,
      isScrollControlled: true,
      builder: (sheet) => SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.8),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SheetHeader(title),
                SheetGroup(
                  children: [
                    // Pinning lives in the host's workspace registry.
                    if (workspaces.ready)
                      SettingsTile(
                        icon: pinned ? AppIcons.pinActive : AppIcons.pin,
                        tinted: false,
                        chevron: false,
                        title: pinned ? context.l10n.shellUnpin : context.l10n.commonPin,
                        onTap: () => Navigator.pop(sheet, pinned ? 'unpin' : 'pin'),
                        trailing: pinIndex < 0 || pins.length < 2
                            ? null
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (pinIndex > 0)
                                    IconButton(
                                      tooltip: context.l10n.shellMovePinUp,
                                      icon: const Icon(AppIcons.keyUp),
                                      onPressed: () => Navigator.pop(sheet, 'pinUp'),
                                    ),
                                  if (pinIndex < pins.length - 1)
                                    IconButton(
                                      tooltip: context.l10n.shellMovePinDown,
                                      icon: const Icon(AppIcons.keyDown),
                                      onPressed: () => Navigator.pop(sheet, 'pinDown'),
                                    ),
                                ],
                              ),
                      ),
                    SettingsTile(
                      icon: AppIcons.rename,
                      tinted: false,
                      chevron: false,
                      title: context.l10n.commonRename,
                      onTap: () => Navigator.pop(sheet, 'rename'),
                    ),
                    SettingsTile(
                      icon: AppIcons.moveToFolder,
                      tinted: false,
                      chevron: false,
                      title: inFolder ? context.l10n.shellMoveToOtherFolder : context.l10n.shellMoveToFolder,
                      onTap: () => Navigator.pop(sheet, 'folder'),
                    ),
                    SettingsTile(
                      icon: AppIcons.share,
                      tinted: false,
                      chevron: false,
                      title: context.l10n.commonShare,
                      onTap: () => Navigator.pop(sheet, 'share'),
                    ),
                    if (pictureShortcut)
                      SettingsTile(
                        icon: AppIcons.addImage,
                        tinted: false,
                        chevron: false,
                        title: context.l10n.iconShortcutChatAdd,
                        onTap: () => Navigator.pop(sheet, 'pictureShortcut'),
                      ),
                    SettingsTile(
                      icon: AppIcons.copy,
                      tinted: false,
                      chevron: false,
                      title: context.l10n.shellCopySessionId,
                      onTap: () => Navigator.pop(sheet, 'copyId'),
                    ),
                    SettingsTile(
                      icon: AppIcons.multiSelect,
                      tinted: false,
                      chevron: false,
                      title: context.l10n.shellMultiSelect,
                      onTap: () => Navigator.pop(sheet, 'select'),
                    ),
                  ],
                ),
                SheetGroup(
                  children: [
                    if (muteKey != null)
                      Consumer(
                        builder: (context, ref, _) {
                          final prefs = ref.watch(notifyPrefsProvider);
                          final muted = prefs.mutedResults.contains(muteKey);
                          return SettingsTile(
                            icon: muted ? AppIcons.notificationsOn : AppIcons.notificationsOff,
                            tinted: false,
                            chevron: false,
                            title: muted ? context.l10n.shellUnmuteResults : context.l10n.shellMuteResults,
                            subtitle: context.l10n.shellMuteResultsHint,
                            onTap: prefs.loaded
                                ? () => Navigator.pop(sheet, muted ? 'unmuteResults' : 'muteResults')
                                : null,
                          );
                        },
                      ),
                    SettingsTile(
                      icon: AppIcons.archive,
                      tinted: false,
                      chevron: false,
                      title: context.l10n.shellArchive,
                      subtitle: s.running ? context.l10n.shellArchiveStopsTurn : null,
                      onTap: () => Navigator.pop(sheet, 'archive'),
                    ),
                    SessionDeleteTile(
                      ids: [s.sessionId],
                      owner: deletionOwner,
                      onTap: () {
                        if (deletionOwner?.isCurrent(ref) == true) Navigator.pop(sheet, 'delete');
                      },
                    ),
                  ],
                ),
                _SessionPluginActionGroups(
                  sessionId: s.sessionId,
                  owner: deletionOwner,
                  onPick: (picked) => Navigator.pop(sheet, picked),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
    final action = quick?.name ?? await choose();
    if (!context.mounted || action == null || deletionOwner == null || !deletionOwner.isCurrent(ref)) return;
    if (action is NativeAction) {
      // DrawerSessionList stays mounted after the sheet closes and across
      // drawer closes (maintainState) / desktop sidebar folds; never pass
      // an active chat's composer since the tile may be another session.
      unawaited(
        runNativeAction(
          context,
          ref,
          action,
          scope: DshGoScope(sessionId: s.sessionId),
          onReveal: onClose,
        ),
      );
      return;
    }
    final messenger = ScaffoldMessenger.maybeOf(context);
    switch (action) {
      case 'muteResults' || 'unmuteResults':
        if (muteKey != null && ref.read(sessionsProvider).value?.any((row) => row.sessionId == s.sessionId) == true) {
          await ref.read(notifyPrefsProvider.notifier).setResultMuted(muteKey, action == 'muteResults');
        }
      case 'pinUp' || 'pinDown':
        await ref.read(drawerViewProvider.notifier).swapPins(pins, pinIndex, pinIndex + (action == 'pinUp' ? -1 : 1));
      case 'pin' || 'unpin':
        try {
          final notifier = ref.read(workspacesProvider.notifier);
          for (final id in organization.pinTargets(s.sessionId)) {
            if (!context.mounted || !deletionOwner.isCurrent(ref)) return;
            await (action == 'pin' ? notifier.pinSession(id) : notifier.unpinSession(id));
          }
        } catch (_) {
          messenger?.showSnackBar(
            SnackBar(content: Text(action == 'pin' ? appL10n.shellPinFailed : appL10n.shellUnpinFailed)),
          );
        }
      case 'copyId':
        await copySessionId(context, s.sessionId);
      case 'share':
        await shareConversation(context, s.sessionId);
      case 'pictureShortcut':
        await showIconShortcutSheet(
          context,
          chat: RecentShortcut(sessionId: s.sessionId, title: title, host: deletionOwner.host),
          isCurrent: () =>
              deletionOwner.current &&
              deletionOwner.container.read(sessionsProvider).value?.any((row) => row.sessionId == s.sessionId) == true,
        );
      case 'folder':
        await moveToFolderFlow(context, ref, [s.sessionId]);
      case 'select':
        ref.read(drawerSelectionProvider.notifier).start(s.sessionId);
      case 'rename':
        final next = await _askTitle(context, s.title?.trim() ?? '');
        if (next == null || next.isEmpty || next == s.title) return;
        if (!context.mounted || !deletionOwner.isCurrent(ref)) return;
        try {
          await ref.read(sessionsProvider.notifier).rename(s.sessionId, next);
        } catch (_) {
          messenger?.showSnackBar(SnackBar(content: Text(appL10n.shellRenameFailed)));
        }
      case 'delete':
        await deleteSessionsFlow(context, ref, [s.sessionId], owner: deletionOwner);
      case 'archive':
        unawaited(
          scheduleArchiveNotice(context, ref, [
            s.sessionId,
          ], s.running ? appL10n.shellChatStoppedArchived(title) : appL10n.shellChatArchived(title)),
        );
    }
  }

  Future<String?> _askTitle(BuildContext context, String initial) {
    return showTextPrompt(
      context,
      title: context.l10n.shellRenameChat,
      initial: initial,
      hint: context.l10n.shellChatTitle,
      maxLength: 80,
    );
  }
}

/// Plugin `session.actions` inside a conversation's long-press/context sheet,
/// grouped by plugin under its display title after the built-in actions.
class _SessionPluginActionGroups extends ConsumerWidget {
  const _SessionPluginActionGroups({required this.sessionId, required this.owner, required this.onPick});

  final String sessionId;
  final SessionDeletionOwner? owner;
  final ValueChanged<NativeAction> onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pluginActions = ref.watch(nativeSessionActionsProvider);
    if (pluginActions.isEmpty) return const SizedBox.shrink();
    final grouped = <String, List<NativeAction>>{};
    for (final action in pluginActions) {
      (grouped[action.package] ??= []).add(action);
    }
    final current = owner?.isCurrent(ref) != false;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final MapEntry(key: pkg, value: actions) in grouped.entries)
          SheetGroup(
            title: ref.watch(nativePluginTitleProvider(pkg)),
            children: [for (final action in actions) _tile(context, ref, action, current: current)],
          ),
      ],
    );
  }

  Widget _tile(BuildContext context, WidgetRef ref, NativeAction action, {required bool current}) {
    final work = action.effects.isEmpty
        ? ref.watch(
            nativeWorkOfProvider(nativeControlKey(action.package, action.surface, action.id, sessionId: sessionId)),
          )
        : null;
    final busy = work != null;
    final enabled = current && !busy;
    final tile = SettingsTile(
      key: ValueKey('drawer-session-action|${action.package}|${action.id}'),
      icon: action.icon ?? AppIcons.plugin,
      tinted: false,
      chevron: false,
      title: action.label,
      subtitle: busy ? work.label ?? context.l10n.plugslotsWorking : null,
      trailing: busy ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 1.8)) : null,
      onTap: enabled
          ? () {
              if (owner?.isCurrent(ref) != false) onPick(action);
            }
          : null,
    );
    return Semantics(
      enabled: enabled,
      child: Opacity(opacity: enabled ? 1 : 0.6, child: tile),
    );
  }
}

/// DS Bot's conversations as one row above the list: the glyph on the 20
/// text line, 「DS Bot」, then a breathing dot while a Bot works and the
/// unread count. Opens the Bot pages.
class DsBotDrawerRow extends ConsumerWidget {
  const DsBotDrawerRow({super.key, required this.running, required this.onTap, this.onLongPress});

  final bool running;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final unread = ref.watch(dsBotInboxProvider.select((i) => i.total));
    final hasBots = ref.watch(dsBotProvider.select((s) => s.ready && s.team!.bots.isNotEmpty));
    final shortcuts = hasBots ? onLongPress : null;
    final shape = Squircle.border(AppShape.md);
    return Semantics(
      button: true,
      label: [
        'DS Bot',
        if (running) l10n.shellCurrentlyRunning,
        if (unread > 0) l10n.shellUnreadCount(unread),
      ].join(l10n.shellSemanticsSeparator),
      onTap: onTap,
      onLongPress: shortcuts,
      onLongPressHint: shortcuts == null ? null : l10n.shellSelectChats,
      excludeSemantics: true,
      child: Pressable(
        scale: 0.985,
        behavior: HitTestBehavior.translucent,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            onLongPress: shortcuts,
            splashFactory: rowSplash(context),
            customBorder: shape,
            child: SizedBox(
              height: 44,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Icon(AppIcons.bot, size: 20, color: scheme.onSurfaceVariant),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'DS Bot',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 15,
                          height: 1.4,
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    if (running) ...[const SizedBox(width: 10), const StatusDot(tone: StatusTone.busy, size: 7)],
                    if (unread > 0) ...[const SizedBox(width: 10), UnreadBadge(unread)],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Loading: a few quiet placeholder rows on the same grid as the real ones,
/// breathing slowly (still under reduced motion).
class _SkeletonList extends StatefulWidget {
  const _SkeletonList();

  @override
  State<_SkeletonList> createState() => _SkeletonListState();
}

class _SkeletonListState extends State<_SkeletonList> with SingleTickerProviderStateMixin {
  late final AnimationController _breath = AnimationController(vsync: this, duration: AppMotion.breath);
  final _passive = PassiveMotionHandle();
  late final Animation<double> _opacity = _breath.drive(
    Tween(begin: 0.55, end: 1.0).chain(CurveTween(curve: AppMotion.std)),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = AppMotion.reduced(context);
    _passive.setActive(!reduced && TickerMode.valuesOf(context).enabled);
    if (reduced) {
      _breath
        ..stop()
        ..value = 1;
    } else if (!_breath.isAnimating) {
      _breath.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _passive.dispose();
    _breath.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final fill = scheme.onSurface.withValues(alpha: scheme.brightness == Brightness.dark ? 0.09 : 0.07);
    Widget bar(double width, double height) => Container(
      width: width,
      height: height,
      decoration: ShapeDecoration(color: fill, shape: const StadiumBorder()),
    );
    const widths = [0.72, 0.5, 0.64, 0.42, 0.58];
    return Semantics(
      label: l10n.shellLoadingChats,
      child: FadeTransition(
        opacity: _opacity,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final row = constraints.maxWidth - 40;
            return ListView(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 19, bottom: 9),
                  child: Align(alignment: Alignment.centerLeft, child: bar(28, 8)),
                ),
                for (final w in widths)
                  SizedBox(
                    height: 44,
                    child: Align(alignment: Alignment.centerLeft, child: bar(row * w, 10)),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Keeps an empty view in the upper third of the list area.
class _Centered extends StatelessWidget {
  const _Centered({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Align(
            alignment: const Alignment(0, -0.4),
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 24), child: child),
          ),
        ),
      ),
    );
  }
}

/// The selected workspace has no conversations yet.
class _WorkspaceEmptyState extends ConsumerWidget {
  const _WorkspaceEmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return _Centered(
      child: EmptyView(
        compact: true,
        icon: AppIcons.folderOpen,
        title: l10n.shellWorkspaceNoChats,
        message: l10n.shellWorkspaceNewChatsHint,
        actionLabel: l10n.remoteWorkspaceAllChats,
        onAction: () => ref.read(workspacePrefsProvider.notifier).select(null),
      ),
    );
  }
}

/// No sessions: either the engine (or remote host) isn't up yet, or there
/// simply are none.
class _EmptyState extends ConsumerWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final host = ref.watch(activeHostProvider);
    if (!host.isLocal) return _RemoteEmptyState(host: host);
    final status = ref.watch(localRuntimeProvider.select((s) => s.status));
    if (status.rootMaintenanceEnabled) {
      return _Centered(
        child: EmptyView(
          compact: true,
          icon: AppIcons.tool,
          title: l10n.fileSharingBannerTitle,
          message: l10n.fileSharingBannerBody,
          actionLabel: l10n.fileSharingBannerExitAndStart,
          onAction: () => unawaited(FileSharingActions.disableRootMaintenance(context, restart: true)),
        ),
      );
    }
    if (ref.watch(homeEngineFailureProvider)) {
      return const SingleChildScrollView(padding: EdgeInsets.fromLTRB(10, 8, 10, 16), child: EngineFailureCard());
    }
    if (status.phase == RuntimePhase.running) {
      final connection = ref.watch(activeConnectionProvider);
      final missingEndpoint = status.baseUrl == null || status.token == null;
      if (connection.hasError || missingEndpoint) {
        return _Centered(
          child: EmptyView(
            compact: true,
            icon: AppIcons.offline,
            title: l10n.commonEngineUnreachable,
            message: l10n.shellChatsLoadFailed,
            actionLabel: l10n.commonRetry,
            onAction: () {
              if (missingEndpoint) {
                unawaited(ref.read(localRuntimeProvider.notifier).refreshStatus());
              } else {
                ref.invalidate(localConnectionProvider);
              }
            },
          ),
        );
      }
    }
    final skipped = ref.watch(
      localRuntimeProvider.select((s) => s.storageIssues.contains(RuntimeStorageIssue.unreadableSession)),
    );
    final view = switch (status.phase) {
      RuntimePhase.running when skipped => EmptyView(
        compact: true,
        icon: AppIcons.warning,
        title: l10n.shellChatsLoadFailed,
        message: l10n.engineSkippedSessionFiles,
        actionLabel: l10n.commonRetry,
        onAction: () => unawaited(ref.read(sessionsProvider.notifier).refresh()),
      ),
      RuntimePhase.running => EmptyView(
        compact: true,
        icon: AppIcons.chat,
        title: l10n.shellNoChatsYet,
        message: l10n.shellNewChatsHint,
      ),
      RuntimePhase.starting => EmptyView(
        compact: true,
        icon: AppIcons.loading,
        title: l10n.shellEngineStarting,
        message: engineStartingDetail(status, l10n) ?? l10n.shellChatsAfterStarting,
      ),
      RuntimePhase.installed || RuntimePhase.error => EmptyView(
        compact: true,
        icon: AppIcons.power,
        title: l10n.shellEngineNotRunning,
        message: l10n.shellChatsAfterStarting,
        actionLabel: l10n.shellStartEngine,
        onAction: () => unawaited(EngineControl.ensureStarted(ProviderScope.containerOf(context))),
      ),
      RuntimePhase.notInstalled when status.runtimeMissing => switch (localMissingCopy(
        l10n,
        available: ref.watch(localRuntimeProvider.select((s) => s.available)),
      )) {
        final copy => EmptyView(
          compact: true,
          icon: AppIcons.thisPhone,
          title: copy.title,
          actionLabel: copy.action,
          onAction: () => unawaited(openLocalInstall(context)),
        ),
      },
      _ => EmptyView(
        compact: true,
        icon: AppIcons.power,
        title: l10n.shellEngineNotRunning,
        message: l10n.shellEngineStatusHint,
      ),
    };
    return _Centered(child: view);
  }
}

/// Empty list on a remote host: connecting, failed (with the reason and a
/// retry), or connected with no conversations yet.
class _RemoteEmptyState extends ConsumerWidget {
  const _RemoteEmptyState({required this.host});

  final HostRef host;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final name = ref.watch(hostNameProvider(host)) ?? l10n.commonRemoteHost;
    final status = ref.watch(hostLinkStatusProvider(host)).value ?? HostLinkStatus.idle;
    final liveConnected = ref.watch(
      activeConnectionProvider.select(
        (c) =>
            !c.isLoading &&
            !c.hasError &&
            c.value != null &&
            c.value!.hasDsh &&
            c.value!.kind == host.kind &&
            c.value!.hostId == host.id,
      ),
    );
    void retry() => ref.read(remoteConnectionProvider(host).notifier).retry();
    final effectivePhase = status.phase == HostLinkPhase.idle && liveConnected ? HostLinkPhase.connected : status.phase;
    final view = switch (effectivePhase) {
      HostLinkPhase.connected => EmptyView(
        compact: true,
        icon: AppIcons.chat,
        title: l10n.shellNoChatsYet,
        message: l10n.shellNewChatsHint,
      ),
      HostLinkPhase.failed => EmptyView(
        compact: true,
        icon: AppIcons.disconnected,
        title: l10n.shellHostUnreachable(name),
        message: status.error?.message ?? l10n.commonConnectionFailed,
        actionLabel: status.error?.retryable ?? true ? l10n.commonRetry : null,
        onAction: retry,
      ),
      HostLinkPhase.reconnecting => EmptyView(
        compact: true,
        icon: AppIcons.reconnecting,
        title: l10n.shellHostReconnecting(name),
        message: status.error?.message,
        actionLabel: l10n.shellRetryNow,
        onAction: retry,
      ),
      _ => EmptyView(
        compact: true,
        icon: AppIcons.reconnecting,
        title: l10n.shellHostConnecting(name),
        message: status.step == null ? l10n.shellHostChatsAfterConnecting : '${status.step!.label}…',
      ),
    };
    return _Centered(child: view);
  }
}

/// The drawer's footer: the host icon opens its details; the name and dropdown
/// switch hosts. 全部功能 and 设置 follow as two equal round buttons.
class IdentityBar extends ConsumerWidget {
  const IdentityBar({
    super.key,
    required this.onHost,
    required this.onFeatures,
    required this.onSettings,
    required this.onRipple,
    this.onSettingsHold,
    this.onLocalDetails,
  });

  final VoidCallback onHost;

  /// Local hosts have engine details, not a remote network path.
  final VoidCallback? onLocalDetails;

  /// 全部功能: what there is to do now. (网页版 is in 全部功能, in 设置 ›
  /// 界面 and in 模式.)
  final VoidCallback onFeatures;
  final VoidCallback onSettings;
  final VoidCallback onRipple;

  /// ⚙ held down: straight to settings search.
  final VoidCallback? onSettingsHold;

  /// The round keys, and the host pill's height beside them.
  static const keySize = 44.0;

  /// 涟漪个人页（3091）。
  static const rippleUrl = 'https://192.168.1.102:3091/home/index.html';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = DshColors.of(context);
    final host = ref.watch(activeHostProvider);
    final name = ref.watch(hostNameProvider(host)) ?? (host.isLocal ? l10n.commonThisPhone : l10n.commonRemoteHost);
    final view = watchHostStatus(ref, host, showRelayPath: true);
    final statusLabel = view.label;
    final retry = watchHostRetry(ref, host);
    final title = Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall);
    final chevron = Icon(AppIcons.dropdown, size: 18, color: colors.textTertiary);
    final tint = hostKindTint(host.kind);
    return Padding(
      // Same 10 / 20 grid as the rows above: the highlight's edge at 10, the
      // avatar on the 20 text line, the last button's edge at 10. The host
      // pill is as tall as the round keys beside it (44; taller only for
      // large text).
      padding: const EdgeInsets.fromLTRB(10, 9, 10, 13),
      child: Row(
        children: [
          Expanded(
            child: Row(
              key: const ValueKey('identity-host-controls'),
              children: [
                const SizedBox(width: 6),
                IconButton(
                  key: const ValueKey('identity-host-details'),
                  tooltip: host.isLocal ? l10n.phoneEngineTitle : l10n.remoteNetworkDetails,
                  onPressed: host.isLocal ? onLocalDetails : () => showRemoteNetworkDetails(context, host),
                  padding: const EdgeInsets.all(4),
                  constraints: const BoxConstraints.tightFor(width: keySize, height: keySize),
                  style: IconButton.styleFrom(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                  icon: DecoratedBox(
                    decoration: ShapeDecoration(color: colors.identity[tint], shape: const CircleBorder()),
                    child: SizedBox.square(
                      dimension: 36,
                      child: Icon(hostKindIcon(host.kind), size: 19, color: colors.onIdentity[tint]),
                    ),
                  ),
                ),
                Expanded(
                  child: Semantics(
                    button: true,
                    label: l10n.shellCurrentHostLabel(name, statusLabel),
                    onTap: onHost,
                    excludeSemantics: true,
                    child: InkWell(
                      key: const ValueKey('identity-host-switcher'),
                      onTap: onHost,
                      customBorder: Squircle.border(AppShape.md),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: IdentityBar.keySize),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Leave the full second line for the status when the retry key appears.
                                    if (retry)
                                      Row(
                                        children: [
                                          Flexible(child: title),
                                          const SizedBox(width: 4),
                                          chevron,
                                        ],
                                      )
                                    else
                                      title,
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        StatusDot(tone: view.tone, size: 6),
                                        const SizedBox(width: 6),
                                        Flexible(
                                          child: AnimatedSwitcher(
                                            duration: AppMotion.of(context, AppMotion.quick),
                                            layoutBuilder: (current, previous) => Stack(
                                              alignment: Alignment.centerLeft,
                                              children: [...previous, ?current],
                                            ),
                                            child: Text(
                                              statusLabel,
                                              key: ValueKey(statusLabel),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppType.tabular(
                                                theme.textTheme.bodySmall!.copyWith(color: colors.textTertiary),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              if (!retry) ...[const SizedBox(width: 4), chevron],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (retry) ...[
            const SizedBox(width: 8),
            _RoundButton(
              icon: AppIcons.reconnecting,
              tooltip: l10n.remoteReconnect,
              onTap: () => ref.read(remoteConnectionProvider(host).notifier).retry(),
            ),
          ],
          if (ref.watch(quickPanelProvider.select((p) => p.showFeaturesButton))) ...[
            const SizedBox(width: 8),
            _RoundButton(icon: AppIcons.allFeatures, tooltip: l10n.hubSettingsAllFeatures, onTap: onFeatures),
          ],
          const SizedBox(width: 8),
          _RoundButton(
            icon: AppIcons.ripple,
            tooltip: '涟漪',
            onTap: onRipple,
          ),
          const SizedBox(width: 8),
          _RoundButton(
            icon: AppIcons.settings,
            tooltip: l10n.commonSettings,
            onTap: onSettings,
            onLongPress: onSettingsHold,
          ),
        ],
      ),
    );
  }

}

/// 44dp pill-glass circle (no blur: the drawer is already glass).
class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.tooltip, required this.onTap, this.onLongPress});

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final hold = onLongPress;
    Widget button = SizedBox.square(
      dimension: IdentityBar.keySize,
      child: GlassSurface(
        tier: GlassTier.pill,
        circle: true,
        onTap: onTap,
        child: Center(child: Icon(icon, size: 22, color: Theme.of(context).colorScheme.onSurface)),
      ),
    );
    if (hold != null) {
      button = GestureDetector(
        onLongPress: () {
          Feel.press();
          hold();
        },
        child: button,
      );
    }
    return Tooltip(
      message: tooltip,
      // Holding it does something of its own.
      triggerMode: hold == null ? null : TooltipTriggerMode.manual,
      child: Semantics(
        button: true,
        label: tooltip,
        onTap: onTap,
        onLongPress: hold,
        excludeSemantics: true,
        child: button,
      ),
    );
  }
}
