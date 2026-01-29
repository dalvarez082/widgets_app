import 'package:flutter/material.dart';

List<Color> colorList = [
  const Color(0xFF6161FF),
  Colors.amber,
  Colors.purpleAccent,
];

class AppTheme {
  final int selectedColor;
  final bool isDarkMode;

  AppTheme({this.selectedColor = 0, required this.isDarkMode})
    : assert(
        selectedColor >= 0 && selectedColor < colorList.length,
        '  selected color must be gre',
      );

  ThemeData getThemeData() => ThemeData(
    useMaterial3: true,
    brightness: isDarkMode ? .dark : .light,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: const AppBarTheme(centerTitle: true),
  );
}
