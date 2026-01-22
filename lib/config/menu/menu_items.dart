import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
];
