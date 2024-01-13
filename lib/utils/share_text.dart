import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

void shareText(BuildContext context, String text, {String? clipboardText}) {
  FutureOr<Null> onErrorCallback(Object? error, StackTrace stackTrace) {
    _setClipboard(context, text, clipboardText);
  }

  SharePlus.instance.share(
      ShareParams(text: text)
  ).onError((error, stacktrace) {
    onErrorCallback(error, stacktrace);
    return ShareResult.unavailable;
  });
}

void _setClipboard(BuildContext context, String text, String? clipboardText) =>
  Clipboard.setData(
      ClipboardData(text: text))
      .then((_) {
        if(clipboardText != null && context.mounted) _showClipboard(context, clipboardText);
  });

void _showClipboard(BuildContext context, String clipboardText) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(clipboardText)));
