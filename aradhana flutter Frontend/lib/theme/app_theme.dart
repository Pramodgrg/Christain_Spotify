// lib/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppColors {
  static const Color darkNavyBlue = Color(0xFF0A1A2F);
  static const Color mutedBlue = Color(0xFF3E5DFF);
  static const Color softWhite = Color(0xFFFFFFFF);
  static const Color grayishBlue = Color(0xFFA5B3C9);
  static const Color lighterNavy = Color(0xFF152B45);
  static const Color skyBlue = Color(0xFF3EC6FF);
}

ThemeData lightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.mutedBlue,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.light(
      primary: AppColors.mutedBlue,
      secondary: AppColors.skyBlue,
      surface: Colors.white,
      onSurface: Colors.black87,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: Colors.black87),
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(color: Colors.black54),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.none,
    ),
  );
}

ThemeData darkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.mutedBlue,
    scaffoldBackgroundColor: AppColors.darkNavyBlue,
    colorScheme: ColorScheme.dark(
      primary: AppColors.mutedBlue,
      secondary: AppColors.skyBlue,
      surface: AppColors.lighterNavy,
      onSurface: AppColors.softWhite,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: AppColors.softWhite),
      bodyLarge: TextStyle(color: AppColors.softWhite),
      bodyMedium: TextStyle(color: AppColors.grayishBlue),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lighterNavy,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.lighterNavy,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.none,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkNavyBlue,
      elevation: 0,
      titleTextStyle: const TextStyle(
        color: AppColors.softWhite,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
