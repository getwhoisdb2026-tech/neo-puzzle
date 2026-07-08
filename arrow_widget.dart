import 'package:flutter/material.dart';

/// Aero Puzzle: soft, pastel, calm palette.
final ThemeData aeroPuzzleTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFF4F6FB),
  primaryColor: const Color(0xFF6C8EF5),
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF6C8EF5),
    brightness: Brightness.light,
  ),
  fontFamily: 'Roboto',
  useMaterial3: true,
);

/// NeonLink: dark background, glowing neon accents.
final ThemeData neonLinkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF0B0B14),
  primaryColor: const Color(0xFF00F0FF),
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF00F0FF),
    brightness: Brightness.dark,
  ),
  fontFamily: 'Roboto',
  useMaterial3: true,
);

class NeonColors {
  static const background = Color(0xFF0B0B14);
  static const node = Color(0xFF00F0FF);
  static const nodeVisited = Color(0xFFFF2FD0);
  static const line = Color(0xFF39FF88);
  static const blocked = Color(0xFF232336);
}
