import 'package:flutter/material.dart';

/// Couleurs de marque et sémantiques — FIXES, ne changent pas avec le thème
/// clair/sombre (copié depuis `Client_Part/lib/core/theme/app_colors.dart`
/// pour rester visuellement aligné avec le reste de l'app "A NAN-NAN").
///
/// Les couleurs de SURFACE (fond, carte, texte, bordure, fond neutre) sont
/// theme-dépendantes et vivent dans [AppColorTokens] — accessible via
/// `context.tokens.xxx`, pas ici.
abstract class AppColors {
  // ── Marque ──────────────────────────────────────────────────
  static const primary = Color(0xFF4B73FF);        // primaryBlue (Client_Part)
  static const secondaryBrand = Color(0xFFFF66F4);  // secondaryPink (Client_Part)

  static const primaryForeground = Colors.white;

  static const primaryGradient = LinearGradient(
    colors: [primary, secondaryBrand],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  // Alias conservés pour ne pas casser les appels existants qui distinguaient
  // gradientHero (header) de gradientPrimary (boutons) — Client_Part n'a
  // qu'un seul dégradé de marque, donc les deux pointent vers le même.
  static const gradientHero = primaryGradient;
  static const gradientPrimary = primaryGradient;

  // ── Sémantique (copié depuis Client_Part AppColors) ─────────
  static const warm = Color(0xFFF59E0B);            // warning
  static const warmSoft = Color(0x1FF59E0B);        // warning @ ~12% opacité

  static const success = Color(0xFF10B981);
  static const successForeground = Colors.white;

  static const destructive = Color(0xFFEF4444);     // error
  static const destructiveForeground = Colors.white;

  // ── Overlay dans le header gradient ─────────────────────────
  /// Fixe : le header est toujours le même dégradé, peu importe le thème.
  static const headerOverlay = Color(0x26FFFFFF);
}
