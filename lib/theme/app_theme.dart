import 'package:flutter/material.dart';

class AppTheme {
  static const primary = Color(0xFFFF7A2F);

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF6F6F6),
    primaryColor: primary,
    fontFamily: 'Poppins',
    cardColor: Colors.white,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.black,
    ),
  );
}
