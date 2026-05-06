import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DevClanColors {
  // Brand
  static const primary = Color(0xFF7C3AED);
  static const primaryLight = Color(0xFF9D6AF5);
  static const primaryDark = Color(0xFF5B21B6);
  static const secondary = Color(0xFF3B82F6);
  static const secondaryLight = Color(0xFF60A5FA);

  // Background
  static const background = Color(0xFF0B0F19);
  static const surface = Color(0xFF141A26);
  static const surfaceElevated = Color(0xFF1C2438);
  static const card = Color(0xFF1A2235);
  static const cardBorder = Color(0xFF252D3E);

  // Text
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFF94A3B8);
  static const textTertiary = Color(0xFF64748B);
  static const textMuted = Color(0xFF475569);

  // Semantic
  static const success = Color(0xFF10B981);
  static const successLight = Color(0xFF34D399);
  static const warning = Color(0xFFF59E0B);
  static const warningLight = Color(0xFFFBBF24);
  static const danger = Color(0xFFEF4444);
  static const dangerLight = Color(0xFFF87171);
  static const info = Color(0xFF06B6D4);

  // Gradients
  static const gradientPrimary = LinearGradient(
    colors: [Color(0xFF7C3AED), Color(0xFF3B82F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientSuccess = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF06B6D4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientFire = LinearGradient(
    colors: [Color(0xFFEF4444), Color(0xFFF59E0B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientBackground = LinearGradient(
    colors: [Color(0xFF0B0F19), Color(0xFF0F1623)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class DevClanTheme {
  static ThemeData get darkTheme {
    final base = ThemeData.dark();
    return base.copyWith(
      scaffoldBackgroundColor: DevClanColors.background,
      primaryColor: DevClanColors.primary,
      colorScheme: const ColorScheme.dark(
        primary: DevClanColors.primary,
        secondary: DevClanColors.secondary,
        surface: DevClanColors.surface,
        error: DevClanColors.danger,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: DevClanColors.textPrimary,
      ),
      textTheme: GoogleFonts.soraTextTheme(base.textTheme).apply(
        bodyColor: DevClanColors.textPrimary,
        displayColor: DevClanColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: DevClanColors.textPrimary),
        titleTextStyle: TextStyle(
          color: DevClanColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: DevClanColors.primary,
        unselectedItemColor: DevClanColors.textTertiary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      cardTheme: CardTheme(
        color: DevClanColors.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: DevClanColors.cardBorder, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DevClanColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: DevClanColors.cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: DevClanColors.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: DevClanColors.primary, width: 2),
        ),
        hintStyle: const TextStyle(color: DevClanColors.textTertiary),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DevClanColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
