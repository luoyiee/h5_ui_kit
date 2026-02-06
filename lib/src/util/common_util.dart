import 'package:flutter/material.dart';
import '../constants/constants.dart';

class CommonUtil {

  /// 判断是否为平板
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.shortestSide >= cTabletMinWidth;
  }

  /// 判断是否为横屏
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// 获取对话框最大宽度
  static double getDialogMaxWidth(BuildContext context) {
    return CommonUtil.isTablet(context) ? 448 : MediaQuery.of(context).size.width - 32;
  }

  /// px 转换为 dp
  static int pxToDp(BuildContext context, int pxValue) {
    final devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    return (pxValue / devicePixelRatio).round();
  }

  /// 获取屏幕宽度
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// 获取屏幕高度
  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

}
