import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FocusTheme {
  // Theme Color System - "Serene Focus" HSL Tailored Colors
  static const Color primaryFocus = Color(0xFF7B61FF);
  static const Color primaryGradientEnd = Color(0xFF5B3CDD);
  static const Color secondaryFlow = Color(0xFFB0E0E6);
  static const Color secondaryFlowDark = Color(0xFF37656B);
  static const Color tertiaryGrowth = Color(0xFF98FB98);
  static const Color tertiaryGrowthDark = Color(0xFF006B20);
  
  static const Color bgVisualQuieting = Color(0xFFF4FAFD);
  static const Color cardLight = Colors.white;
  static const Color darkCharcoal = Color(0xFF2D3436);
  static const Color onSurfaceVariant = Color(0xFF484555);
  static const Color outlineVariant = Color(0xFFBBCBBB);
  
  // Custom Gradients
  static const Gradient primaryGradient = LinearGradient(
    colors: [primaryFocus, primaryGradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static Gradient secondaryGradient = LinearGradient(
    colors: [secondaryFlow, secondaryFlow.withOpacity(0.3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient tertiaryGradient = LinearGradient(
    colors: [tertiaryGrowth.withOpacity(0.3), tertiaryGrowth],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Soft Ambient Diffused Shadow for cards (ADHD low arousal spec)
  static List<BoxShadow> softGlowShadow = [
    BoxShadow(
      color: primaryFocus.withOpacity(0.08),
      blurRadius: 32,
      spreadRadius: -4,
      offset: const Offset(0, 16),
    ),
  ];

  // Card Decorations
  static BoxDecoration pebbleCardDecoration({
    Color color = cardLight,
    BorderRadiusGeometry? borderRadius,
    bool showBorder = true,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: borderRadius ?? BorderRadius.circular(32), // 32px rounded pebble card
      border: showBorder ? Border.all(color: Colors.white.withOpacity(0.8), width: 1.5) : null,
      boxShadow: softGlowShadow,
    );
  }

  // Active Selected Card Decorations
  static BoxDecoration activeGoalCardDecoration = BoxDecoration(
    gradient: primaryGradient,
    borderRadius: BorderRadius.circular(32),
    boxShadow: [
      BoxShadow(
        color: primaryFocus.withOpacity(0.3),
        blurRadius: 24,
        offset: const Offset(0, 8),
      )
    ],
  );

  static BoxDecoration activeMoodCardDecoration = BoxDecoration(
    color: const Color(0xFFE5DEFF),
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: primaryFocus, width: 2),
  );

  // Material Theme Data
  static ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: bgVisualQuieting,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryFocus,
        primary: primaryFocus,
        background: bgVisualQuieting,
        surface: cardLight,
        onSurface: darkCharcoal,
      ),
      textTheme: GoogleFonts.nunitoSansTextTheme().copyWith(
        displayLarge: GoogleFonts.nunitoSans(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: darkCharcoal,
          letterSpacing: -0.5,
        ),
        headlineMedium: GoogleFonts.nunitoSans(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: darkCharcoal,
        ),
        bodyLarge: GoogleFonts.nunitoSans(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          color: darkCharcoal,
          height: 1.6,
        ),
        bodyMedium: GoogleFonts.nunitoSans(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: onSurfaceVariant,
          height: 1.6,
        ),
        labelLarge: GoogleFonts.hankenGrotesk(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: onSurfaceVariant,
        ),
      ),
    );
  }
}
