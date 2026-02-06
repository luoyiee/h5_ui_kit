import 'package:flutter/material.dart';
import '../view/common_dialog.dart';

class DialogManager {

  /// 通用选择框
  static Future<void> showCommonDialog({
    required BuildContext context,
    String? titleStr,
    String? messageStr,
    String? confirmStr,
    String? cancelStr,
    bool barrierDismissible = true,
    bool canPop = true,
    bool showCancelButton = false,
    bool isDark = false,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) {
        return PopScope(
          canPop: canPop,
          child: CommonDialog(
            titleStr: titleStr,
            messageStr: messageStr,
            confirmStr: confirmStr,
            cancelStr: cancelStr,
            onConfirm: onConfirm,
            onCancel: onCancel,
            showCancelButton: showCancelButton,
            isDark: isDark,
          ),
        );
      },
    );
  }
}
