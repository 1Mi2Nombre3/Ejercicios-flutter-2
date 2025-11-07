import 'dart:math';
import 'package:flutter/material.dart';

class Exercise1Screen extends StatefulWidget {
  const Exercise1Screen({super.key});

  @override
  State<Exercise1Screen> createState() => _Exercise1ScreenState();
}

class _Exercise1ScreenState extends State<Exercise1Screen> {
  final TextEditingController _nController = TextEditingController();
  final TextEditingController _listNumberController = TextEditingController();

  List<int> _numbers = [];
  double? _mediana;
  List<int> _modas = [];
  int? _rango;
  String? _error;

  void _generarYCalcular() {
    setState(() {
      _error = null;
      _numbers = [];
      _mediana = null;
      _modas = [];
      _rango = null;

      final nText = _nController.text.trim();
      final listText = _listNumberController.text.trim();

      if (nText.isEmpty || listText.isEmpty) {
        _error = 'Ingresa ambos valores: cantidad N y tu número de lista.';
        return;
      }

      final n = int.tryParse(nText);
      final listNum = int.tryParse(listText);

      if (n == null || n <= 0) {
        _error = 'Cantidad N inválida. Debe ser un entero positivo.';
        return;
      }
      if (listNum == null || listNum < 0) {
        _error = 'Número de lista inválido. Debe ser un entero >= 0.';
        return;
      }

      final rnd = Random(listNum);
      _numbers = List.generate(n, (_) => rnd.nextInt(201) - 100);

      // Cálculos
      _calcularMediana();
      _calcularModa();
      _calcularRango();
    });
  }

  void _calcularMediana() {
    if (_numbers.isEmpty) return;
    final sorted = List<int>.from(_numbers)..sort();
    final n = sorted.length;
    if (n % 2 == 1) {
      _mediana = sorted[n ~/ 2].toDouble();
    } else {
      final a = sorted[n ~/ 2 - 1];
      final b = sorted[n ~/ 2];
      _mediana = (a + b) / 2.0;
    }
  }

  void _calcularModa() {
    if (_numbers.isEmpty) return;
    final freq = <int, int>{};
    for (var v in _numbers) {
      freq[v] = (freq[v] ?? 0) + 1;
    }
    var maxFreq = 0;
    for (var count in freq.values) {
      if (count > maxFreq) maxFreq = count;
    }
    _modas = freq.entries
        .where((e) => e.value == maxFreq)
        .map((e) => e.key)
        .toList()
      ..sort();
  }

  void _calcularRango() {
    if (_numbers.isEmpty) return;
    final mx = _numbers.reduce((a, b) => a > b ? a : b);
    final mn = _numbers.reduce((a, b) => a < b ? a : b);
    _rango = mx - mn;
  }

  @override
  void dispose() {
    _nController.dispose();
    _listNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 1 - Números (estadísticos)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.only(top: 8, bottom: 4),
              alignment: Alignment.center,
              child: const Text(
                'Jhonatan Nina Selaez — CI: 12991670',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Encabezado visual
            Container(
              height: 110,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Generador y estadísticas',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('Ingresa N y tu número de lista para generar datos.',
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Formulario de entrada
            Card(
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _nController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Cantidad N',
                        hintText: 'Ej: 12',
                        prefixIcon: Icon(Icons.format_list_numbered),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _listNumberController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Número de lista (seed)',
                        hintText: 'Tu número de lista (ej: 5)',
                        prefixIcon: Icon(Icons.confirmation_num),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _generarYCalcular,
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Generar y calcular'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            // limpiar
                            _nController.clear();
                            _listNumberController.clear();
                            setState(() {
                              _numbers = [];
                              _mediana = null;
                              _modas = [];
                              _rango = null;
                              _error = null;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[300]),
                          child: const Icon(Icons.clear, color: Colors.black54),
                        )
                      ],
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 8),
                      Text(_error!, style: const TextStyle(color: Colors.red)),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Resultados
            if (_numbers.isNotEmpty) ...[
              Text('Resultados',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),

              // Lista original (horizontally scrollable chips)
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Lista generada:'),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 48,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final val = _numbers[index];
                            return Chip(
                              label: Text('$val'),
                              backgroundColor: Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withValues(alpha: 0.12),
                            );
                          },
                          separatorBuilder: (_, __) => const SizedBox(width: 6),
                          itemCount: _numbers.length,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Tarjetas con mediana, moda y rango (diseño en fila/columna)
              Row(
                children: [
                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            const Icon(Icons.linear_scale, size: 28),
                            const SizedBox(height: 6),
                            const Text('Mediana'),
                            const SizedBox(height: 6),
                            Text(
                              _mediana != null ? _mediana!.toStringAsFixed(2) : '-',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            const Icon(Icons.star, size: 28),
                            const SizedBox(height: 6),
                            const Text('Moda(s)'),
                            const SizedBox(height: 6),
                            Text(
                              _modas.isNotEmpty ? _modas.join(', ') : '-',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(Icons.swap_vert, size: 28),
                      const SizedBox(width: 12),
                      const Text('Rango:'),
                      const SizedBox(width: 8),
                      Text(
                        _rango != null ? '$_rango' : '-',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const Spacer(),
                      // botón para regenerar con el mismo seed
                      ElevatedButton.icon(
                        onPressed: () {
                          // regenera usando los mismos valores ingresados (si existen)
                          _generarYCalcular();
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Regenerar'),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),
            ] else ...[
              // guía si no hay datos
              Center(
                child: Text(
                  'Aún no hay datos generados.\nIntroduce N y tu número de lista y pulsa "Generar y calcular".',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ),
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
