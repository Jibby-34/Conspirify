// import 'dart:typed_data';
// import 'dart:io';
// import 'package:path_provider/path_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:screenshot/screenshot.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// Screenshot and sharing are not supported on Flutter Web currently due to package incompatibility.
// To re-enable for mobile, uncomment and update accordingly.

import 'package:flutter/material.dart';
class ShareService {
  static Future<void> shareAsNeonImage(BuildContext context, Widget widget, String theory) async {
    // Not supported on web; do nothing.
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      const SnackBar(content: Text('Sharing as image is only supported on mobile devices.')),
    );
  }
}
