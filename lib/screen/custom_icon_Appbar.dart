import 'package:flutter/material.dart';

class CustomIconAppbar extends StatelessWidget {
  final VoidCallback? onTap;

  const CustomIconAppbar({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.white.withValues(alpha: 0.5),
        ),
        child: const Icon(Icons.search, color: Colors.white, size: 25),
      ),
    );
  }
}
