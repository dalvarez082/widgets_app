import 'package:flutter/material.dart';

class UiControlScreen extends StatelessWidget {
  static const String name = 'control_screen';
  const UiControlScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UI Controls')),
      body: const UIControlView(),
    );
  }
}

class UIControlView extends StatefulWidget {
  const UIControlView({super.key});

  @override
  State<UIControlView> createState() => _UIControlViewState();
}

enum Transportation { car, plane, boat, submarine }

class _UIControlViewState extends State<UIControlView> {
  bool isDeveloper = true;
  Transportation? selectedTransportation = Transportation.car;
  bool? wantsBreakfast = false;
  bool? wantsLaunch = false;
  bool? wantsDinner = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SwitchListTile(
          title: const Text('Developer mode'),
          subtitle: const Text('Controles adicionales'),
          value: isDeveloper,
          onChanged: (value) => setState(() {
            isDeveloper = !isDeveloper;
          }),
        ),

        RadioGroup<Transportation>(
          groupValue: selectedTransportation,
          onChanged: (value) {
            setState(() {
              selectedTransportation = value;
            });
          },
          child: ExpansionTile(
            title: const Text('Vehículo de trasporte'),
            subtitle: Text('$selectedTransportation'),
            children: const [
              RadioListTile<Transportation>(
                value: Transportation.car,
                title: Text('Car'),
                subtitle: Text('Viajar por carro'),
              ),
              RadioListTile<Transportation>(
                value: Transportation.plane,
                title: Text('Plane'),
                subtitle: Text('Viajar por avion'),
              ),
              RadioListTile<Transportation>(
                value: Transportation.boat,
                title: Text('Boat'),
                subtitle: Text('Viajar por bote'),
              ),
              RadioListTile<Transportation>(
                value: Transportation.submarine,
                title: Text('Submarine'),
                subtitle: Text('Viajar por submarino'),
              ),
            ],
          ),
        ),

        CheckboxListTile(
          title: const Text('Desayuno'),
          value: wantsBreakfast,
          onChanged: (value) => setState(() {
            wantsBreakfast = value;
          }),
        ),
        CheckboxListTile(
          title: const Text('Almuerzo'),
          value: wantsLaunch,
          onChanged: (value) => setState(() {
            wantsLaunch = value;
          }),
        ),
        CheckboxListTile(
          title: const Text('Cena'),
          value: wantsDinner,
          onChanged: (value) => setState(() {
            wantsDinner = value;
          }),
        ),
      ],
    );
  }
}
