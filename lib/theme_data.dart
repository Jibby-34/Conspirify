import 'package:flutter/material.dart';

class NeonTheme {
  static ThemeData get theme {
    return ThemeData(
      fontFamily: 'RobotoMono',
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF00fff7),
      scaffoldBackgroundColor: const Color(0xFF0a0a18),
      colorScheme: ColorScheme.dark(
        primary: const Color(0xFF00fff7),
        secondary: const Color(0xFFf500c7),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: Colors.white,
          fontSize: 30,
          fontWeight: FontWeight.bold,
          shadows: [Shadow(blurRadius: 20, color: Color(0xFF00fff7), offset: Offset(0, 0))],
        ),
        titleMedium: TextStyle(
          color: Color(0xFF00fff7),
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.2,
        ),
        bodyLarge: TextStyle(
          color: Colors.white,
          fontSize: 18,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(const Color(0xFF00fff7)),
          elevation: MaterialStateProperty.all(16),
          shape: MaterialStateProperty.all(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20))
          ),
          shadowColor: MaterialStateProperty.all(const Color(0xFF00fff7).withOpacity(0.7)),
        ),
      ),
    );
  }
}
