import 'package:flutter/material.dart';

class Exercise4Screen extends StatefulWidget {
  const Exercise4Screen({super.key});

  @override
  State<Exercise4Screen> createState() => _Exercise4ScreenState();
}

class _Exercise4ScreenState extends State<Exercise4Screen> {
  final TextEditingController _valorController = TextEditingController();
  String _desde = 'm';
  String _hacia = 'cm';
  String _resultado = '';
  String _mensaje = '';
  int? _ciFinal;

  final List<String> _unidadesPar = ['m', 'cm', 'km'];
  final List<String> _unidadesImpar = ['m', 'mm', 'cm'];

  void _determinarUnidades() {
    if (_ciFinal == null) {
      setState(() => _mensaje = 'Primero ingresa tu CI y presiona "Aceptar".');
      return;
    }
    final esPar = _ciFinal! % 2 == 0;
    setState(() {
      _desde = esPar ? 'm' : 'm';
      _hacia = esPar ? 'cm' : 'mm';
      _mensaje = 'Usando sistema de unidades: ${esPar ? "m, cm y km" : "m, mm y cm"}';
    });
  }
  double convertirLongitud(double valor, String desde, String hacia) {
  const factores = {'m': 1.0, 'cm': 0.01, 'mm': 0.001, 'km': 1000.0};
  if (!factores.containsKey(desde) || !factores.containsKey(hacia)) return valor;
  final enMetros = valor * factores[desde]!;
  return enMetros / factores[hacia]!;
}


  void _convertir() {
    setState(() {
      _resultado = '';
      final valorText = _valorController.text.trim();
      if (valorText.isEmpty) {
        _mensaje = 'Ingresa un valor numérico.';
        return;
      }
      final valor = double.tryParse(valorText);
      if (valor == null) {
        _mensaje = 'Valor inválido.';
        return;
      }
      final convertido = convertirLongitud(valor, _desde, _hacia);
      _resultado = '$valor $_desde = ${convertido.toStringAsFixed(3)} $_hacia';
      _mensaje = 'Conversión realizada correctamente.';
    });
  }

  @override
  void dispose() {
    _valorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 4 - Conversor de longitudes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surface.withValues(alpha: 0.96),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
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
                  height: 90,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      colors: [
                        Colors.indigo.shade400,
                        Colors.blue.shade200,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Conversor de longitudes\nm, cm, mm, km',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      children: [
                        TextField(
                          onChanged: (v) => _ciFinal = int.tryParse(v),
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Tu CI (solo número)',
                            prefixIcon: Icon(Icons.badge_outlined),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: _determinarUnidades,
                          icon: const Icon(Icons.check),
                          label: const Text('Aceptar CI y definir unidades'),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _valorController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Valor a convertir',
                            prefixIcon: Icon(Icons.straighten),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _desde,
                                items: (_ciFinal == null
                                        ? _unidadesPar
                                        : (_ciFinal! % 2 == 0 ? _unidadesPar : _unidadesImpar))
                                    .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                                    .toList(),
                                onChanged: (v) => setState(() => _desde = v!),
                                decoration: const InputDecoration(labelText: 'Desde'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _hacia,
                                items: (_ciFinal == null
                                        ? _unidadesPar
                                        : (_ciFinal! % 2 == 0 ? _unidadesPar : _unidadesImpar))
                                    .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                                    .toList(),
                                onChanged: (v) => setState(() => _hacia = v!),
                                decoration: const InputDecoration(labelText: 'Hacia'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _convertir,
                                icon: const Icon(Icons.swap_horiz),
                                label: const Text('Convertir'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _valorController.clear();
                                  _resultado = '';
                                  _mensaje = '';
                                });
                              },
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]),
                              child: const Icon(Icons.clear, color: Colors.black),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (_resultado.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    color: Colors.lightBlue.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        _resultado,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                Text(
                  _mensaje,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.black87),
                ),
                const Spacer(),
                Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'Sistema actual: ${_ciFinal == null ? "-" : (_ciFinal! % 2 == 0 ? "m, cm, km" : "m, mm, cm")}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
