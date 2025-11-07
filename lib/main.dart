import 'package:flutter/material.dart';
import 'screens/ejer1.dart';
import 'screens/ejer2.dart';
import 'screens/ejer3.dart';
import 'screens/ejer4.dart';
import 'screens/ejer5.dart';
import 'screens/ejer6.dart';
import 'screens/ejer7.dart';
import 'screens/ejer8.dart';
import 'screens/ejer9.dart';
import 'screens/ejer10.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Práctica Dart - Menú',
      // quitar la banda de DEBUG
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/': (context) => const MyHomePage(title: 'PRÁCTICA DART EJERCICIOS'),
        '/ejer1': (context) => const Exercise1Screen(),
        '/ejer2': (context) => const Exercise2Screen(),
        '/ejer3': (context) => const Exercise3Screen(),
        '/ejer4': (context) => const Exercise4Screen(),
        '/ejer5': (context) => const Exercise5Screen(),
        '/ejer6': (context) => const Exercise6Screen(),
        '/ejer7': (context) => const Exercise7Screen(),
        '/ejer8': (context) => const Exercise8Screen(),
        '/ejer9': (context) => const Exercise9Screen(),
        '/ejer10': (context) => const Exercise10Screen(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  // datos de botones: ruta, icono y texto
  static final List<_MenuItem> menuItems = List.generate(10, (index) {
    final i = index + 1;
    return _MenuItem(
      route: '/ejer$i',
      label: 'Ejercicio $i',
      icon: Icons.list_alt,
    );
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: menuItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.6,
          ),
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return _DecoratedMenuButton(item: item);
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha:0.06),
              blurRadius: 6,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Jhonatan Nina Selaez - CI: 12991670',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuItem {
  final String route;
  final String label;
  final IconData icon;
  _MenuItem({required this.route, required this.label, required this.icon});
}

class _DecoratedMenuButton extends StatelessWidget {
  final _MenuItem item;
  const _DecoratedMenuButton({required this.item});

  @override
  Widget build(BuildContext context) {
    // tarjeta decorada con gradiente, sombra e InkWell para efecto tap
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.pushNamed(context, item.route),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary.withValues(alpha: 0.95),
                Theme.of(context).colorScheme.secondary.withValues(alpha: 0.12),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha:0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, size: 28, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  item.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }
}
