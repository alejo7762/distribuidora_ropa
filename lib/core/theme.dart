import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF0A5EB7); // azul corporativo
  static const Color accentColor = Color(0xFF1C7ED6);  // azul más claro
  static const Color background = Color(0xFFF8F9FA);   // gris claro

  static ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    scaffoldBackgroundColor: background,
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
      bodyMedium: TextStyle(
        fontSize: 16, color: Colors.black87),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.white,
      titleTextStyle: TextStyle(
        fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
      iconTheme: IconThemeData(color: Colors.black),
    ),
  );
}
