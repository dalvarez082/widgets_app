import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/menu/menu_items.dart';

import '../../presentation/screen/screen.dart';

// GoRouter configuration
final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: HomeScreen.name,
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    ...appMenuItems.map(
      (r) => GoRoute(path: r.link, name: r.name, builder: r.builder),
    ),
  ],
);
