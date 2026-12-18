import 'dart:math' as math;

import 'package:flutter/material.dart';

/// 整轮过程超过这么多行，或工具/中间消息达到下面的次数时，展开改走有界懒列表。
/// 27 次工具调用夹着思考时，行数往往刚过旧的 40 行线，真机上仍会一次建完全部子行。
const kTurnProcessLazyRows = 12;
const kTurnProcessLazyTools = 8;
const kTurnProcessLazyMessages = 8;

/// 工具组超过这么多次调用时，展开改走有界懒列表。
const kToolGroupLazyTools = 6;

/// 收起的工具组最多同时挂这么多实时行。
const kToolGroupLiveCap = 16;

/// 行内 diff 最多排这么多行，其余进全文页。
const kDiffInlineMaxLines = 200;

/// 展开后的懒列表高度：不超过半屏多一点，也不超过 480。
double lazyExpandHeight(BuildContext context) {
  final height = MediaQuery.sizeOf(context).height;
  return math.min(480, height * 0.55);
}

/// 展开区自己滚，不跟外层聊天列表抢 [PrimaryScrollController]。
class LazyExpandList extends StatelessWidget {
  const LazyExpandList({super.key, required this.itemCount, required this.itemBuilder});

  final int itemCount;
  final NullableIndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: lazyExpandHeight(context),
      child: ListView.builder(
        primary: false,
        padding: EdgeInsets.zero,
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      ),
    );
  }
}
