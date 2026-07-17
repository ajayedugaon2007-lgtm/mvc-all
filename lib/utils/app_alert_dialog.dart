import 'package:flutter/material.dart';

class AppAlertDialog {
  static Future show(
      BuildContext context,
      String title,
      String msg,
      ) {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(title),
          content: Text(msg),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                    context);
              },
              child:
              const Text(
                  "OK"),
            )
          ],
        );
      },
    );
  }
}