import 'dart:io';

import 'package:file_picker/file_picker.dart';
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


Future<List<File>> pickImages() async {
  List<File> images = [];

  try {
    var files = await FilePicker.pickFiles(
      type: FileType.image,
    );

    if (files.isNotEmpty) {
      for (int i = 0; i < files.length; i++) {
        images.add(File(files[i].path!));
      }
    }
  } catch (e) {
    debugPrint(e.toString());
  }

  return images;
}