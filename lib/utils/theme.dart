import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFFa6e611);
  static const Color backgroundColor = Color(0xFF0D0D0D);
  static const Color surfaceColor = Color(0xFF1A1A1A);
  static const Color cardColor = Color(0xFF2A2A2A);
  static const Color textPrimaryColor = Color(0xFFFFFFFF);
  static const Color textSecondaryColor = Color(0xFF9E9E9E);
  static const Color accentColor = Color(0xFF333333);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: MaterialColor(0xFFa6e611, {
        50: const Color(0xFFf4fce5),
        100: const Color(0xFFe7f7c7),
        200: const Color(0xFFd1ef92),
        300: const Color(0xFFb8e458),
        400: const Color(0xFFa6e611),
        500: const Color(0xFF8bc000),
        600: const Color(0xFF6f9900),
        700: const Color(0xFF547300),
        800: const Color(0xFF3a4d00),
        900: const Color(0xFF1f2600),
      }),
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      cardColor: cardColor,
      dividerColor: accentColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textPrimaryColor),
        titleTextStyle: TextStyle(
          color: textPrimaryColor,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: textSecondaryColor,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: textPrimaryColor, fontSize: 32, fontWeight: FontWeight.bold),
        displayMedium: TextStyle(color: textPrimaryColor, fontSize: 28, fontWeight: FontWeight.bold),
        displaySmall: TextStyle(color: textPrimaryColor, fontSize: 24, fontWeight: FontWeight.bold),
        headlineLarge: TextStyle(color: textPrimaryColor, fontSize: 22, fontWeight: FontWeight.w600),
        headlineMedium: TextStyle(color: textPrimaryColor, fontSize: 20, fontWeight: FontWeight.w600),
        headlineSmall: TextStyle(color: textPrimaryColor, fontSize: 18, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: textPrimaryColor, fontSize: 16, fontWeight: FontWeight.normal),
        bodyMedium: TextStyle(color: textPrimaryColor, fontSize: 14, fontWeight: FontWeight.normal),
        bodySmall: TextStyle(color: textSecondaryColor, fontSize: 12, fontWeight: FontWeight.normal),
        labelLarge: TextStyle(color: textPrimaryColor, fontSize: 14, fontWeight: FontWeight.w500),
        labelMedium: TextStyle(color: textSecondaryColor, fontSize: 12, fontWeight: FontWeight.w500),
        labelSmall: TextStyle(color: textSecondaryColor, fontSize: 10, fontWeight: FontWeight.w500),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        hintStyle: const TextStyle(color: textSecondaryColor),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}