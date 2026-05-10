
library;

import 'package:flutter/material.dart';

class AppTheme {
  // ── Brand Colors ──────────────────────────────────────────
  static const Color primaryBlue = Color(0xFF1565C0);      // Main blue
  static const Color primaryDark = Color(0xFF0D47A1);       // Darker blue
  static const Color accentOrange = Color(0xFFFF8F00);      // Warm accent
  static const Color accentYellow = Color(0xFFFFC107);      // Highlight
  static const Color backgroundLight = Color(0xFFF5F7FA);   // Light bg
  static const Color backgroundCard = Color(0xFFFFFFFF);    // Card bg
  static const Color textDark = Color(0xFF212121);          // Primary text
  static const Color textMedium = Color(0xFF616161);        // Secondary text
  static const Color textLight = Color(0xFFFFFFFF);         // On-dark text
  static const Color successGreen = Color(0xFF2E7D32);      // Success states
  static const Color errorRed = Color(0xFFC62828);          // Error states

  // ── Metro Line Colors ─────────────────────────────────────
  static const Color line1Color = Color(0xFF1565C0);  // Blue - Line 1
  static const Color line2Color = Color(0xFFC62828);  // Red  - Line 2
  static const Color line3Color = Color(0xFF2E7D32);  // Green - Line 3

  /// Returns the themed color for a given metro line number
  static Color lineColor(int line) {
    switch (line) {
      case 1:
        return line1Color;
      case 2:
        return line2Color;
      case 3:
        return line3Color;
      default:
        return primaryBlue;
    }
  }

  /// Returns the display name for a given metro line number
  static String lineName(int line) {
    switch (line) {
      case 1:
        return 'Line 1 (Helwan – El-Marg)';
      case 2:
        return 'Line 2 (Shobra – El-Mounib)';
      case 3:
        return 'Line 3 (Adly Mansour – Kit Kat)';
      default:
        return 'Line $line';
    }
  }

  // ── Text Styles (Large & Readable) ────────────────────────
  static const TextStyle headingLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textDark,
    letterSpacing: 0.5,
  );

  static const TextStyle headingMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: textDark,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: textDark,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: textMedium,
    height: 1.4,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: textLight,
    letterSpacing: 1.0,
  );

  static const TextStyle labelText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: primaryBlue,
  );

  // ── Spacing & Sizing ──────────────────────────────────────
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXL = 32.0;
  static const double borderRadius = 16.0;
  static const double borderRadiusLarge = 24.0;
  static const double buttonHeight = 60.0;       // Large touch target
  static const double inputHeight = 60.0;        // Large input fields
  static const double iconSize = 28.0;

  // ── Shadows ───────────────────────────────────────────────
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.08),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> buttonShadow = [
    BoxShadow(
      color: primaryBlue.withValues(alpha: 0.3),
      blurRadius: 12,
      offset: const Offset(0, 6),
    ),
  ];

  // ── ThemeData ─────────────────────────────────────────────
  static ThemeData get themeData => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: backgroundLight,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryBlue,
          foregroundColor: textLight,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: textLight,
          ),
        ),
      );
}
