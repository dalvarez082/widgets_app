import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/config/router/app_router.dart';
import 'package:widgets_app/config/theme/app_theme.dart';
import 'package:widgets_app/presentation/provider/theme_provider.dart';

void main() => runApp(const ProviderScope(child: MyApp()));

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectColorTheme = ref.watch(selectColorThemeProvider);
    final isDarkMode = ref.watch(isDarkModeProvider);

    return MaterialApp.router(
      // themeMode: isDarkMode ? .dark : .light,
      theme: AppTheme(
        selectedColor: selectColorTheme,
        isDarkMode: isDarkMode,
      ).getThemeData(),
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      title: 'Material App',
    );
  }
}
