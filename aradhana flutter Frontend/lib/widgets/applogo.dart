import 'package:flutter/material.dart';

class Applogo extends StatelessWidget {
  final double height;
  final double width;
  const Applogo({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return Image.asset(
      'assets/logo.png',
      height: height,
      width: width,
      color: isDarkMode ? Colors.white : null,
    );
  }
}
