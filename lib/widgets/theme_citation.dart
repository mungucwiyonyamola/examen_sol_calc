import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF21335D);
  static const Color lightBg = Color(0xFFFFEEEE);

  static ThemeData theme = ThemeData(
    scaffoldBackgroundColor: lightBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
    ),
    textTheme: TextTheme(
      titleLarge: GoogleFonts.kavoon(fontSize: 24, color: primary),
      bodyMedium: GoogleFonts.inter(fontSize: 14, color: primary),
    ),
  );
}
