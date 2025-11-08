import 'package:avodha/core/colors.dart';
import 'package:flutter/material.dart';

void showCustomSnackBar (BuildContext context, String content) {
  ScaffoldMessenger.of(context)..hideCurrentSnackBar()
  ..showSnackBar(
    SnackBar(content: Text(content),
    backgroundColor: AppPallete.gradient2,
    )
  );
}