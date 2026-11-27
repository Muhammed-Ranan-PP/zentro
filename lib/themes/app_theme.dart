import 'package:flutter/material.dart';

class AppTheme {
  static  Color background = Color.fromARGB(255, 15, 17, 30);
  static  Color cardColor = Color.fromARGB(255, 27, 30, 47);
  static  Color primary = Color.fromARGB(255, 139, 92, 246);
  static  Color secondary = Color.fromARGB(255, 91, 62, 190);
  static  Color textColor = Colors.white;
  static  Color greyColor = Color.fromARGB(255, 150, 150, 165);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    primaryColor: primary,
    appBarTheme:  AppBarTheme(
      backgroundColor: background,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme:  ColorScheme.dark(primary: primary, surface: cardColor),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
