import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_color_tokens.dart';

class AppTheme {
  static ThemeData light() => _build(AppColorTokens.light, Brightness.light);
  static ThemeData dark() => _build(AppColorTokens.dark, Brightness.dark);

  /// Construit le ThemeData à partir des tokens (bg/card/ink/muted/line) —
  /// commun aux deux modes, seuls les tokens changent. Les couleurs de
  /// marque/sémantique (AppColors) restent identiques dans les deux appels.
  static ThemeData _build(AppColorTokens t, Brightness brightness) {
    final base = brightness == Brightness.dark
        ? ThemeData.dark(useMaterial3: true)
        : ThemeData.light(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: t.bg,
      extensions: [t],
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: AppColors.primary,
        onPrimary: AppColors.primaryForeground,
        secondary: t.canvas,
        onSecondary: t.ink,
        surface: t.card,
        onSurface: t.ink,
        error: AppColors.destructive,
        onError: AppColors.destructiveForeground,
        outline: t.line,
      ),
      // Typographie : Sora (display) + Inter (body)
      textTheme: GoogleFonts.interTextTheme(base.textTheme).copyWith(
        // Sora pour titres
        displayLarge: GoogleFonts.sora(
          fontSize: 32, fontWeight: FontWeight.w700, color: t.ink,
        ),
        displayMedium: GoogleFonts.sora(
          fontSize: 28, fontWeight: FontWeight.w700, color: t.ink,
        ),
        displaySmall: GoogleFonts.sora(
          fontSize: 24, fontWeight: FontWeight.w700, color: t.ink,
        ),
        headlineMedium: GoogleFonts.sora(
          fontSize: 20, fontWeight: FontWeight.w700, color: t.ink,
        ),
        headlineSmall: GoogleFonts.sora(
          fontSize: 16, fontWeight: FontWeight.w700, color: t.ink,
        ),
        titleLarge: GoogleFonts.sora(
          fontSize: 14, fontWeight: FontWeight.w700, color: t.ink,
        ),
        titleMedium: GoogleFonts.sora(
          fontSize: 12, fontWeight: FontWeight.w700, color: t.ink,
        ),
        // Inter pour body
        bodyLarge: GoogleFonts.inter(
          fontSize: 16, color: t.ink,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14, color: t.ink,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 12, color: t.muted,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 10, fontWeight: FontWeight.w600,
          color: t.muted, letterSpacing: 0.8,
        ),
      ),
      cardTheme: CardThemeData(
        color: t.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: t.line, width: 0.5),
        ),
        margin: EdgeInsets.zero,
        shadowColor: Colors.black,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.primaryForeground,
          minimumSize: const Size(44, 44), // touch target min 44pt
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.sora(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: t.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: t.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: t.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        labelStyle: GoogleFonts.inter(color: t.muted),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: t.card,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: t.muted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: DividerThemeData(
        color: t.line,
        thickness: 0.5,
      ),
    );
  }
}
