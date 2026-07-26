import 'package:flutter/material.dart';

/// Design tokens that change between light and dark mode.
///
/// Copie fidèle de `Client_Part/lib/core/theme/app_color_tokens.dart` —
/// mêmes valeurs, même mécanisme (`ThemeExtension`), pour rester visuellement
/// et techniquement aligné avec le reste de l'app "A NAN-NAN".
/// Les couleurs de marque (bleu/rose/vert/orange/rouge) ne changent PAS
/// avec le thème et restent dans [AppColors].
@immutable
class AppColorTokens extends ThemeExtension<AppColorTokens> {
  final Color bg;
  final Color card;
  final Color ink;
  final Color muted;
  final Color line;
  final Color canvas;
  final Color orbBlue;
  final Color orbPink;
  final Color orbGreen;
  final List<BoxShadow> shadowSm;
  final List<BoxShadow> shadow;
  final List<BoxShadow> shadowLg;

  const AppColorTokens({
    required this.bg,
    required this.card,
    required this.ink,
    required this.muted,
    required this.line,
    required this.canvas,
    required this.orbBlue,
    required this.orbPink,
    required this.orbGreen,
    required this.shadowSm,
    required this.shadow,
    required this.shadowLg,
  });

  static const light = AppColorTokens(
    bg: Color(0xFFFCFBF8),
    card: Color(0xFFFFFFFF),
    ink: Color(0xFF1C1C1C),
    muted: Color(0xFF6B6B70),
    line: Color(0xFFEAE9E5),
    canvas: Color(0xFFE9E8E3),
    orbBlue: Color(0xFFE9EEFF),
    orbPink: Color(0xFFFFF0FE),
    orbGreen: Color(0xFFEAFBF4),
    shadowSm: [BoxShadow(color: Color(0x0D1C1C1C), blurRadius: 10, offset: Offset(0, 2))],
    shadow: [BoxShadow(color: Color(0x0F1C1C1C), blurRadius: 24, offset: Offset(0, 6))],
    shadowLg: [BoxShadow(color: Color(0x1C1C1C1C), blurRadius: 42, offset: Offset(0, 16))],
  );

  static const dark = AppColorTokens(
    bg: Color(0xFF121318),
    card: Color(0xFF1C1E25),
    ink: Color(0xFFF7F7F5),
    muted: Color(0xFFAAACB5),
    line: Color(0xFF30333D),
    canvas: Color(0xFF090A0D),
    orbBlue: Color(0xFF1A2143),
    orbPink: Color(0xFF37203A),
    orbGreen: Color(0xFF133429),
    shadowSm: [BoxShadow(color: Color(0x38000000), blurRadius: 12, offset: Offset(0, 3))],
    shadow: [BoxShadow(color: Color(0x42000000), blurRadius: 24, offset: Offset(0, 8))],
    shadowLg: [BoxShadow(color: Color(0x6B000000), blurRadius: 48, offset: Offset(0, 18))],
  );

  @override
  AppColorTokens copyWith({
    Color? bg,
    Color? card,
    Color? ink,
    Color? muted,
    Color? line,
    Color? canvas,
    Color? orbBlue,
    Color? orbPink,
    Color? orbGreen,
    List<BoxShadow>? shadowSm,
    List<BoxShadow>? shadow,
    List<BoxShadow>? shadowLg,
  }) {
    return AppColorTokens(
      bg: bg ?? this.bg,
      card: card ?? this.card,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      line: line ?? this.line,
      canvas: canvas ?? this.canvas,
      orbBlue: orbBlue ?? this.orbBlue,
      orbPink: orbPink ?? this.orbPink,
      orbGreen: orbGreen ?? this.orbGreen,
      shadowSm: shadowSm ?? this.shadowSm,
      shadow: shadow ?? this.shadow,
      shadowLg: shadowLg ?? this.shadowLg,
    );
  }

  @override
  AppColorTokens lerp(ThemeExtension<AppColorTokens>? other, double t) {
    if (other is! AppColorTokens) return this;
    return AppColorTokens(
      bg: Color.lerp(bg, other.bg, t)!,
      card: Color.lerp(card, other.card, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      line: Color.lerp(line, other.line, t)!,
      canvas: Color.lerp(canvas, other.canvas, t)!,
      orbBlue: Color.lerp(orbBlue, other.orbBlue, t)!,
      orbPink: Color.lerp(orbPink, other.orbPink, t)!,
      orbGreen: Color.lerp(orbGreen, other.orbGreen, t)!,
      shadowSm: t < 0.5 ? shadowSm : other.shadowSm,
      shadow: t < 0.5 ? shadow : other.shadow,
      shadowLg: t < 0.5 ? shadowLg : other.shadowLg,
    );
  }
}

/// Accès pratique : `context.tokens.bg`
extension AppColorTokensX on BuildContext {
  AppColorTokens get tokens =>
      Theme.of(this).extension<AppColorTokens>() ?? AppColorTokens.light;
}
