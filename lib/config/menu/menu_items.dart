import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/presentation/screen/counter/counter_screen.dart';
import 'package:widgets_app/presentation/screen/theme_changer/theme_changer_screen.dart';

import '../../presentation/screen/screen.dart';

class MenuItems {
  final String title;
  final String subTitle;
  final String link;
  final String name;
  final Widget Function(BuildContext, GoRouterState) builder;
  final IconData icon;

  const MenuItems({
    required this.title,
    required this.subTitle,
    required this.link,
    required this.name,
    required this.builder,
    required this.icon,
  });
}

final List<MenuItems> appMenuItems = [
  MenuItems(
    title: 'Botones',
    subTitle: 'Varios botones de flutter',
    link: '/buttons',
    name: 'button_screen',
    builder: (context, state) => const ButtonsScreen(),
    icon: Icons.smart_button_outlined,
  ),
  MenuItems(
    title: 'Tarjetas',
    subTitle: 'Un contenedor estilizado',
    link: '/cards',
    name: 'cards_screen',
    builder: (context, state) => const CardsScreen(),
    icon: Icons.credit_card,
  ),
  MenuItems(
    title: 'ProgressIndication',
    subTitle: 'Generados y controlados',
    link: '/progress',
    name: 'progress_screen',
    builder: (context, state) => const ProgressScreen(),
    icon: Icons.refresh_rounded,
  ),
  MenuItems(
    title: 'SnackBar',
    subTitle: 'SnackBar example',
    link: '/snackbar',
    name: 'snackbar_screen',
    builder: (context, state) => const SnackbarScreen(),
    icon: Icons.info_outline,
  ),
  MenuItems(
    title: 'Animated',
    subTitle: 'Animate example',
    link: '/animated',
    name: 'animated_screen',
    builder: (context, state) => const AnimatedScreen(),
    icon: Icons.check_box_outline_blank_rounded,
  ),
  MenuItems(
    title: 'UI Control',
    subTitle: 'Controls example',
    link: '/control',
    name: 'control_screen',
    builder: (context, state) => const UiControlScreen(),
    icon: Icons.local_convenience_store_outlined,
  ),
  MenuItems(
    title: 'App tutorial',
    subTitle: 'Tutorial  example',
    link: '/tutorial',
    name: 'tutorial_screen',
    builder: (context, state) => const AppTutorialScreen(),
    icon: Icons.screenshot_outlined,
  ),
  MenuItems(
    title: 'Infinite Scroll',
    subTitle: 'List infinite y refresh',
    link: '/infinite',
    name: 'infinite_screen',
    builder: (context, state) => const InfiniteScrollScreen(),
    icon: Icons.bathroom_outlined,
  ),
  MenuItems(
    title: 'Counter Scroll',
    subTitle: 'Counter scroll',
    link: '/counter',
    name: 'counter_screen',
    builder: (context, state) => const CounterScreen(),
    icon: Icons.six_k_outlined,
  ),
  MenuItems(
    title: 'theme Scroll',
    subTitle: 'theme selected',
    link: '/theme',
    name: 'theme_screen',
    builder: (context, state) => const ThemeChangerScreen(),
    icon: Icons.color_lens_outlined,
  ),
];
