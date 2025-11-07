import 'dart:math';
import 'package:flutter/material.dart';

class Exercise3Screen extends StatefulWidget {
  const Exercise3Screen({super.key});

  @override
  State<Exercise3Screen> createState() => _Exercise3ScreenState();
}

class _Exercise3ScreenState extends State<Exercise3Screen> {
  final TextEditingController _listNumberController = TextEditingController();
  List<int> _original = [];
  List<int> _absList = [];
  List<int> _negatives = [];
  String _metodoIteracion = '';

  void _generarListas() {
    setState(() {
      _original = [];
      _absList = [];
      _negatives = [];
      _metodoIteracion = '';

      final seedText = _listNumberController.text.trim();
      if (seedText.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Introduce tu número de lista (seed).')),
        );
        return;
      }

      final seed = int.tryParse(seedText);
      if (seed == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Número de lista inválido.')),
        );
        return;
      }

      final rnd = Random(seed);
      _original = List<int>.generate(12, (_) => rnd.nextInt(101) - 50);
      final esPar = seed % 2 == 0;
      _metodoIteracion = esPar ? 'for' : 'forEach';
      if (esPar) {
        for (int i = 0; i < _original.length; i++) {
          _absList.add(_original[i].abs());
        }
      } else {
        _original.forEach((v) {
          _absList.add(v.abs());
        });
      }
      _negatives = _original.where((v) => v < 0).toList()
        ..sort((a, b) => b.compareTo(a)); // descendente
    });
  }

  void _limpiar() {
    setState(() {
      _listNumberController.clear();
      _original = [];
      _absList = [];
      _negatives = [];
      _metodoIteracion = '';
    });
  }

  @override
  void dispose() {
    _listNumberController.dispose();
    super.dispose();
  }

  Widget _buildChipsForList(List<int> values) {
    if (values.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Text('— vacío —', style: TextStyle(color: Colors.grey)),
      );
    }
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: values.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final val = values[index];
          final color = val >= 0 ? Colors.green[50] : Colors.red[50];
          final textColor = val >= 0 ? Colors.green[800] : Colors.red[800];
          return Chip(
            backgroundColor: color,
            label: Text('$val', style: TextStyle(color: textColor)),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 3 - Transformaciones de lista'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surface.withValues(alpha: 0.98),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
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
                // Cabecera creativa
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.transform, size: 28),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Transformaciones con 12 enteros\n(usa for si tu número de lista es par, forEach si es impar)',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Panel de control
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        TextField(
                          controller: _listNumberController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Número de lista (seed)',
                            hintText: 'Ej: 5',
                            prefixIcon: Icon(Icons.confirmation_num),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _generarListas,
                                icon: const Icon(Icons.auto_awesome_mosaic),
                                label: const Text('Generar 12 enteros'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _limpiar,
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]),
                              child: const Icon(Icons.clear, color: Colors.black87),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Indicador del método usado
                        Row(
                          children: [
                            const Icon(Icons.info_outline, size: 18, color: Colors.black54),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _metodoIteracion.isEmpty
                                    ? 'Aún no generado'
                                    : 'Método de iteración usado: $_metodoIteracion',
                                style: const TextStyle(color: Colors.black87),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Secciones de resultados
                Expanded(
                  child: ListView(
                    children: [
                      // Lista original
                      Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.list, size: 20),
                                  SizedBox(width: 8),
                                  Text('Lista original (12 valores)'),
                                ],
                              ),
                              const SizedBox(height: 10),
                              _buildChipsForList(_original),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Valores absolutos
                      Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.exposure, size: 20),
                                  SizedBox(width: 8),
                                  Text('Valores absolutos (misma longitud)'),
                                ],
                              ),
                              const SizedBox(height: 10),
                              _buildChipsForList(_absList),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Solo negativos
                      Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        color: _negatives.isEmpty ? Colors.grey[50] : null,
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.remove_circle_outline, size: 20),
                                  SizedBox(width: 8),
                                  Text('Solo negativos (ordenados mayor → menor)'),
                                ],
                              ),
                              const SizedBox(height: 10),
                              _buildChipsForList(_negatives),
                              const SizedBox(height: 8),
                              Text(
                                _negatives.isEmpty
                                    ? 'No hay valores negativos en la lista generada.'
                                    : 'Cantidad de negativos: ${_negatives.length}',
                                style: const TextStyle(color: Colors.black87),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Explicación breve del método (para que el usuario vea que se usó for o forEach)
                      Card(
                        color: Colors.grey[50],
                        elevation: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            _metodoIteracion.isEmpty
                                ? 'Genera la lista para ver cómo se construyen las transformaciones.'
                                : _metodoIteracion == 'for'
                                    ? 'Se usó un bucle for para iterar la lista original y construir la lista de valores absolutos.'
                                    : 'Se usó forEach para iterar la lista original y construir la lista de valores absolutos.',
                            style: const TextStyle(color: Colors.black87),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
