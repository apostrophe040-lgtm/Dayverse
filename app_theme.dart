import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF0B0E12);
  static const surface = Color(0xFF141A21);
  static const surface2 = Color(0xFF1B232D);
  static const accent = Color(0xFF8AA9FF);
  static const accentSoft = Color(0xFF243653);
  static const text = Color(0xFFF3F5F8);
  static const muted = Color(0xFF929BA8);
  static const border = Color(0xFF28313D);
  static const success = Color(0xFF8CCFB2);
}

class AppTheme {
  static ThemeData get dark {
    final scheme = const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.success,
      surface: AppColors.surface,
      error: Color(0xFFFF8D8D),
      onPrimary: Color(0xFF0B0E12),
      onSurface: AppColors.text,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: -1.2, color: AppColors.text),
        headlineMedium: TextStyle(fontSize: 25, fontWeight: FontWeight.w700, letterSpacing: -0.7, color: AppColors.text),
        titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w650, color: AppColors.text),
        titleMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text),
        bodyLarge: TextStyle(fontSize: 15, color: AppColors.text, height: 1.4),
        bodyMedium: TextStyle(fontSize: 13, color: AppColors.muted, height: 1.4),
        labelMedium: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: .5),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: const Color(0xFF10151B),
        indicatorColor: AppColors.accentSoft,
        labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
          fontSize: 10,
          fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
          color: states.contains(WidgetState.selected) ? AppColors.text : AppColors.muted,
        )),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface2,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        hintStyle: const TextStyle(color: AppColors.muted),
      ),
    );
  }
}
