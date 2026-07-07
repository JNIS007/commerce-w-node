import 'package:flutter/material.dart';

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

void showSnackBar(BuildContext context, String text) {
  final messenger = context.mounted ? ScaffoldMessenger.maybeOf(context) : null;
  final snackBar = SnackBar(content: Text(text));

  if (messenger != null) {
    messenger.showSnackBar(snackBar);
    return;
  }

  rootScaffoldMessengerKey.currentState?.showSnackBar(snackBar);
}
