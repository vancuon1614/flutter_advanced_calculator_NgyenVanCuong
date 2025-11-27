import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // Màu sắc theo yêu cầu đề bài [cite: 28]
  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    primaryColor: const Color(0xFF1E1E1E),
    colorScheme: const ColorScheme.light(
      secondary: Color(0xFF424242),
      tertiary: Color(0xFFFF6B6B), // Accent
    ),
    useMaterial3: true,
  );

  // Màu sắc theo yêu cầu đề bài [cite: 29]
  static final darkTheme = ThemeData(
    scaffoldBackgroundColor: const Color(0xFF121212), // Dark Primary
    primaryColor: const Color(0xFF121212),
    colorScheme: const ColorScheme.dark(
      secondary: Color(0xFF2C2C2C),
      tertiary: Color(0xFF4ECDC4), // Dark Accent
    ),
    useMaterial3: true,
  );

  void toggleTheme(bool isOn) {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
