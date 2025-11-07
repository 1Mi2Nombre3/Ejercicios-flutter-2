import 'dart:math';
import 'package:flutter/material.dart';

class Exercise9Screen extends StatefulWidget {
  const Exercise9Screen({super.key});

  @override
  State<Exercise9Screen> createState() => _Exercise9ScreenState();
}

class _Exercise9ScreenState extends State<Exercise9Screen> {
  final TextEditingController _nController = TextEditingController();
  final TextEditingController _guessController = TextEditingController();
  int? _maxN;
  int? _secret;
  int _attempts = 0;
  String _mensaje = '';
  List<String> _historial = [];
  bool _juegoActivo = false;

  void _iniciarJuego() {
  setState(() {
    _mensaje = '';
    _historial.clear();
    _attempts = 0;
    _maxN = 65;
    final rnd = Random(DateTime.now().microsecondsSinceEpoch);
    _secret = rnd.nextInt(_maxN!) + 1;
    _juegoActivo = true;
    _mensaje = 'Juego iniciado. Adivina un número entre 1 y $_maxN';
  });
}


  void _intentarAdivinar() {
    if (!_juegoActivo || _secret == null) {
      setState(() => _mensaje = 'Primero inicia el juego con tu número de lista.');
      return;
    }
    final gText = _guessController.text.trim();
    final g = int.tryParse(gText);
    if (g == null) {
      setState(() => _mensaje = 'Ingresa un número válido para adivinar.');
      return;
    }
    setState(() {
      _attempts++;
      if (g == _secret) {
        _historial.add('Intento $_attempts: $g → Correcto 🎉');
        _mensaje = '¡Acertaste en $_attempts intentos! Número: $_secret';
        _juegoActivo = false;
      } else if (g < _secret!) {
        _historial.add('Intento $_attempts: $g → Mayor');
        _mensaje = 'El número secreto es mayor que $g.';
      } else {
        _historial.add('Intento $_attempts: $g → Menor');
        _mensaje = 'El número secreto es menor que $g.';
      }
      _guessController.clear();
    });
  }

  void _reiniciarTodo() {
    setState(() {
      _nController.clear();
      _guessController.clear();
      _maxN = null;
      _secret = null;
      _attempts = 0;
      _mensaje = '';
      _historial.clear();
      _juegoActivo = false;
    });
  }

  @override
  void dispose() {
    _nController.dispose();
    _guessController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 9 - Adivina el número secreto'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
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
                  Container(
                    height: 86,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.surface.withValues(alpha: 0.96),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    child: const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Juego: Adivina el número secreto\nEl límite superior (N) es tu número de lista',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          TextField(
                            controller: _nController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Tu número de lista (N)',
                              prefixIcon: Icon(Icons.confirmation_num),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _iniciarJuego,
                                  icon: const Icon(Icons.play_arrow),
                                  label: const Text('Iniciar juego'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: _reiniciarTodo,
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.withValues(alpha: 0.2)),
                                child: const Icon(Icons.refresh, color: Colors.black54),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _mensaje,
                            style: TextStyle(color: _juegoActivo ? Colors.green.shade700 : Colors.black87),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          TextField(
                            controller: _guessController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: _juegoActivo ? 'Introduce tu intento' : 'Inicia el juego primero',
                              prefixIcon: const Icon(Icons.numbers),
                            ),
                            enabled: _juegoActivo,
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _juegoActivo ? _intentarAdivinar : null,
                                  icon: const Icon(Icons.check_circle),
                                  label: const Text('Intentar'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: _juegoActivo
                                    ? () {
                                        setState(() {
                                          final gText = _guessController.text.trim();
                                          final g = int.tryParse(gText);
                                          if (g != null) {
                                            _historial.add('Intento ${_attempts + 1}: $g → Salteado (no contado)');
                                            _guessController.clear();
                                          }
                                        });
                                      }
                                    : null,
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.withValues(alpha: 0.12)),
                                child: const Icon(Icons.skip_next, color: Colors.black87),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text('Historial de intentos', style: TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 8),
                            Expanded(
                              child: _historial.isEmpty
                                  ? Center(child: Text(_juegoActivo ? 'Aún no hay intentos' : 'Inicia el juego para ver intentos'))
                                  : ListView.separated(
                                      itemCount: _historial.length,
                                      separatorBuilder: (_, __) => const Divider(height: 8),
                                      itemBuilder: (context, index) {
                                        final h = _historial[index];
                                        return ListTile(
                                          dense: true,
                                          leading: CircleAvatar(child: Text('${index + 1}')),
                                          title: Text(h),
                                        );
                                      },
                                    ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Intentos: $_attempts'),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    setState(() {
                                      _historial.clear();
                                      _attempts = 0;
                                    });
                                  },
                                  icon: const Icon(Icons.clear_all),
                                  label: const Text('Limpiar historial'),
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.withValues(alpha: 0.12)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

