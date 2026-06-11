import 'package:flutter/material.dart';

/// Centralised design tokens for the app.
/// Keeps colour, spacing, and radius values out of widget trees.
abstract class AppTheme {
  // ── Palette ──────────────────────────────────────────────────────────────
  static const Color backgroundTop = Color(0xFF1A1A2E);
  static const Color backgroundBottom = Color(0xFF16213E);
  static const Color cardBackground = Color(0xFF0F3460);
  static const Color accent = Color(0xFFE94560);
  static const Color accentLight = Color(0xFFFF6B8A);
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFFB0B8CC);
  static const Color dividerColor = Color(0xFF2A3F6F);

  // ── Gradients ────────────────────────────────────────────────────────────
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [backgroundTop, backgroundBottom],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [accent, accentLight],
  );

  // ── Spacing ───────────────────────────────────────────────────────────────
  static const double spacingXS = 4.0;
  static const double spacingSM = 8.0;
  static const double spacingMD = 16.0;
  static const double spacingLG = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;

  // ── Border radius ─────────────────────────────────────────────────────────
  static const double radiusMD = 12.0;
  static const double radiusLG = 20.0;
  static const double radiusXL = 28.0;
  static const double radiusFull = 999.0;

  // ── Elevation / shadow ────────────────────────────────────────────────────
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.35),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> buttonShadow = [
    BoxShadow(
      color: accent.withOpacity(0.40),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];

  // ── MaterialApp ThemeData ─────────────────────────────────────────────────
  static ThemeData get themeData => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: accent,
          secondary: accentLight,
          surface: cardBackground,
        ),
        scaffoldBackgroundColor: backgroundBottom,
      );
}
