import 'package:flutter/material.dart';

final List<Color> colorList = [
  const Color(0xFF6161FF),
  Colors.amber,
  Colors.purpleAccent,
];

class AppTheme {
  final int selectedColor;

  AppTheme({this.selectedColor = 0})
    : assert(
        selectedColor >= 0 && selectedColor < colorList.length,
        '  selected color must be gre',
      );

  ThemeData getThemeData() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: const AppBarTheme(centerTitle: true),
  );
}
