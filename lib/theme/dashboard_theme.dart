import 'package:flutter/material.dart';

abstract final class DashboardColors {
  static const background = Color(0xFF0B1120);
  static const surface = Color(0xFF111827);
  static const surfaceElevated = Color(0xFF162033);
  static const border = Color(0xFF24324A);
  static const borderHover = Color(0xFF38BDF8);

  static const primary = Color(0xFF38BDF8);
  static const secondary = Color(0xFF6366F1);
  static const emerald = Color(0xFF10B981);
  static const amber = Color(0xFFF59E0B);
  static const red = Color(0xFFEF4444);

  static const textPrimary = Color(0xFFF8FAFC);
  static const textSecondary = Color(0xFF94A3B8);
  static const textMuted = Color(0xFF64748B);
}

ThemeData buildDashboardTheme() {
  const colorScheme = ColorScheme.dark(
    primary: DashboardColors.primary,
    secondary: DashboardColors.secondary,
    surface: DashboardColors.surface,
    onPrimary: DashboardColors.background,
    onSecondary: DashboardColors.textPrimary,
    onSurface: DashboardColors.textPrimary,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: DashboardColors.background,
    dividerColor: DashboardColors.border,
    snackBarTheme: SnackBarThemeData(
      backgroundColor: DashboardColors.surfaceElevated,
      contentTextStyle: const TextStyle(
        color: DashboardColors.textPrimary,
        fontSize: 13,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: DashboardColors.border),
      ),
    ),
  );
}
