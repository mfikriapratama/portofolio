import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/portfolio_data.dart';
import 'web_link_stub.dart' if (dart.library.js_interop) 'web_link_web.dart';

Future<void> handleContactAction(
  BuildContext context,
  ContactLink contact,
) {
  return openExternalLink(
    context,
    label: contact.label,
    clipboardValue: contact.value,
    url: contact.url,
  );
}

Future<void> openExternalLink(
  BuildContext context, {
  required String label,
  required String clipboardValue,
  required String url,
}) async {
  final opened = openExternalUrlImpl(url);
  await Clipboard.setData(ClipboardData(text: clipboardValue));

  if (!context.mounted) return;

  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;

  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 3),
      content: Text(
        opened
            ? 'Membuka $label ($clipboardValue) — juga disalin ke clipboard.'
            : '$label disalin ke clipboard: $clipboardValue',
      ),
    ),
  );
}
