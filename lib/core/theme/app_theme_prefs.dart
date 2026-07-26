import 'package:shared_preferences/shared_preferences.dart';

/// Persiste le choix manuel clair/sombre (toggle manuel, pas de suivi
/// système). Chargé de façon SYNCHRONE au démarrage — avant `runApp()` —
/// pour éviter un flash du mauvais thème. Copie fidèle de
/// `Client_Part/lib/core/theme/app_theme_prefs.dart`.
class AppThemePrefs {
  AppThemePrefs._();

  static const String _key = 'nn_dark_mode';
  static bool _isDark = false;

  static bool get isDark => _isDark;

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _isDark = prefs.getBool(_key) ?? false;
  }

  static Future<void> setDark(bool value) async {
    _isDark = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }
}
