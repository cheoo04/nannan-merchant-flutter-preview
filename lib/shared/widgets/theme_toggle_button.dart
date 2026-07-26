import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/theme_cubit.dart';

/// Bouton rond dans le header (même style que [NotificationBellButton])
/// pour basculer entre thème clair et sombre.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    return Semantics(
      label: isDark ? 'Passer en mode clair' : 'Passer en mode sombre',
      button: true,
      child: GestureDetector(
        onTap: () => context.read<ThemeCubit>().toggle(),
        child: Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(color: AppColors.headerOverlay, shape: BoxShape.circle),
          child: Icon(
            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            color: Colors.white,
            size: 18,
          ),
        ),
      ),
    );
  }
}
