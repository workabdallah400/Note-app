import 'package:flutter/material.dart';

import 'primary%20color.dart';

class AddFextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;

  const AddFextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      cursorColor: PrimaryColor,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(fontSize: 15, color: Colors.white54),
        border: buildBorder(),
        enabledBorder: buildBorder(),
        focusedBorder: buildBorder(PrimaryColor),
      ),
    );
  }

  OutlineInputBorder buildBorder([Color? color]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color ?? Colors.white),
    );
  }
}
