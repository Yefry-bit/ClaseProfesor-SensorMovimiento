import 'package:ejercicio/ui/clases/list.dart';
import 'package:ejercicio/ui/device/hardware_screen.dart';
import 'package:flutter/material.dart';

/// Sesión 2 · Laboratorio
/// Usa [LayoutBuilder] + breakpoints de Material 3 para decidir si la
/// navegación se muestra como [NavigationBar] (compacto) o como
/// [NavigationRail] (medio / expandido). SafeArea evita notches y barras
/// del sistema.
class AdaptiveShell extends StatefulWidget {
  const AdaptiveShell({super.key});

  @override
  State<AdaptiveShell> createState() => _AdaptiveShellState();
}

class _AdaptiveShellState extends State<AdaptiveShell> {
  int _indice = 0;

  static const _destinos = [
    NavigationDestination(icon: Icon(Icons.school_outlined), selectedIcon: Icon(Icons.school), label: 'Clases'),
    NavigationDestination(icon: Icon(Icons.memory_outlined), selectedIcon: Icon(Icons.memory), label: 'Hardware'),
  ];

  static const _paginas = [ClaseList(), HardwareScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final ancho = constraints.maxWidth;

            // Breakpoints de Material 3: compacto < 600, medio 600-840, expandido > 840
            final esCompacto = ancho < 600;

            if (esCompacto) {
              // Compacto: contenido a pantalla completa, navegación abajo.
              return IndexedStack(index: _indice, children: _paginas);
            }

            // Medio / Expandido: NavigationRail lateral.
            final extendido = ancho > 840;
            return Row(
              children: [
                NavigationRail(
                  selectedIndex: _indice,
                  onDestinationSelected: (i) => setState(() => _indice = i),
                  extended: extendido,
                  labelType: extendido ? NavigationRailLabelType.none : NavigationRailLabelType.all,
                  destinations: _destinos
                      .map((d) => NavigationRailDestination(icon: d.icon, selectedIcon: d.selectedIcon, label: Text(d.label)))
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: IndexedStack(index: _indice, children: _paginas)),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: LayoutBuilder(
        builder: (context, constraints) {
          // El propio Scaffold no conoce el ancho de LayoutBuilder de arriba,
          // así que usamos MediaQuery para decidir si mostramos la barra.
          final ancho = MediaQuery.of(context).size.width;
          if (ancho >= 600) return const SizedBox.shrink();
          return NavigationBar(
            selectedIndex: _indice,
            onDestinationSelected: (i) => setState(() => _indice = i),
            destinations: _destinos,
          );
        },
      ),
    );
  }
}
