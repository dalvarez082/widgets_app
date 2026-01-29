import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:widgets_app/config/theme/app_theme.dart';

final isDarkModeProvider = StateProvider<bool>((ref) => false);

// provider inmutable

final colorsProvider = Provider((ref) => colorList);

// color seleccionado

final selectColorThemeProvider = StateProvider<int>((ref) => 0);
