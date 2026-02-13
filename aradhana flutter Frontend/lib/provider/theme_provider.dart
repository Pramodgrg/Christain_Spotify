// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  // Updated method to check dark mode without using window
  bool isDarkMode(BuildContext context) {
    if (_themeMode == ThemeMode.system) {
      final platformBrightness = MediaQuery.platformBrightnessOf(context);
      return platformBrightness == Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }
}
