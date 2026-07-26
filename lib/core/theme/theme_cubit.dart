import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_theme_prefs.dart';

/// Bascule manuelle clair/sombre (icône lune/soleil), pas de suivi système.
/// Persistée localement pour survivre aux redémarrages. Copie fidèle de
/// `Client_Part/lib/core/theme/theme_cubit.dart`.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(AppThemePrefs.isDark ? ThemeMode.dark : ThemeMode.light);

  bool get isDark => state == ThemeMode.dark;

  Future<void> toggle() async {
    final next = isDark ? ThemeMode.light : ThemeMode.dark;
    emit(next);
    await AppThemePrefs.setDark(next == ThemeMode.dark);
  }
}
