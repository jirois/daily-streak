import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized design tokens for the "Kinetic Scrapbook" visual identity.
///
/// Junior-dev note: never scatter raw Color(0xFF...) values across widget
/// files. Every color, radius, and spacing value used more than once lives
/// here. When the designer inevitably says "make the green a bit warmer",
/// you change ONE line and the whole app updates. This is the difference
/// between a themeable app and a maintenance nightmare six months from now.
class AppColors {
  AppColors._();

  // Primary accent — the signature "Duolingo-esque" neon green from the brief.
  static const Color primaryGreen = Color(0xFF58CC02);
  static const Color primaryGreenDark = Color(0xFF3F9401);

  // Category accent colors (seen in the Stats "Category Breakdown" section).
  static const Color health = Color(0xFF58CC02);
  static const Color learning = Color(0xFF3B9EFF);
  static const Color habits = Color(0xFFFF9F1C);

  // Surfaces — light and dark scrapbook modes.
  static const Color lightBg = Color(0xFFFAF9F9);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color darkBg = Color(0xFF15161A);
  static const Color darkSurface = Color(0xFF1E2025);
  static const Color darkSurfaceAlt = Color(0xFF25272D);

  // Text
  static const Color darkTextPrimary = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xFF9A9CA5);
  static const Color lightTextPrimary = Color(0xFF1B1C1F);
  static const Color lightTextSecondary = Color(0xFF6B6D76);

  // "Washi tape" accent — used as small decorative strips on card headers.
  static const Color tapePink = Color(0xFFFFC5D3);
  static const Color tapeYellow = Color(0xFFFFE28A);
}

/// Reusable spacing scale so padding/margins stay consistent (multiples of 4).
class AppSpacing {
  AppSpacing._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

/// Reusable corner radius scale — the scrapbook look leans on soft, chunky
/// rounded corners (cards read like photo cut-outs, not sharp UI chrome).
class AppRadius {
  AppRadius._();
  static const double card = 20;
  static const double chip = 14;
  static const double pill = 100;
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primaryGreen,
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkTextPrimary,
      ),
      textTheme: textTheme.apply(
        bodyColor: AppColors.darkTextPrimary,
        displayColor: AppColors.darkTextPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkBg,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.darkTextPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
      ),
    );
  }

  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.lightBg,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primaryGreen,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightTextPrimary,
      ),
      textTheme: textTheme.apply(
        bodyColor: AppColors.lightTextPrimary,
        displayColor: AppColors.lightTextPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightBg,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.lightTextPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
      ),
    );
  }
}
