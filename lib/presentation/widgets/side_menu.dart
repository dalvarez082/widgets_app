import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/menu/menu_items.dart';

class SideMenu extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const SideMenu({super.key, required this.scaffoldKey});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  int navDrawerIndex = 0;
  final List<MenuItems> menuItems = appMenuItems;
  @override
  Widget build(BuildContext context) {
    return NavigationDrawer(
      selectedIndex: navDrawerIndex,
      onDestinationSelected: (value) {
        setState(() {
          navDrawerIndex = value;
          context.push(menuItems[navDrawerIndex].link);
          widget.scaffoldKey.currentState?.closeDrawer();
        });
      },
      children: [
        ...menuItems
            .sublist(0, 3)
            .map(
              (e) => NavigationDrawerDestination(
                icon: Icon(e.icon),
                label: Text(e.title),
              ),
            ),

        const Padding(
          padding: .symmetric(vertical: 8, horizontal: 30),
          child: Divider(height: 30, thickness: 1),
        ),

        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
          child: Text('More option'),
        ),

        ...menuItems
            .sublist(3)
            .map(
              (e) => NavigationDrawerDestination(
                icon: Icon(e.icon),
                label: Text(e.title),
              ),
            ),
      ],
    );
  }
}
