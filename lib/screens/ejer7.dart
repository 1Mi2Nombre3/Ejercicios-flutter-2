import 'package:flutter/material.dart';

class Matriz2D {
  final List<List<num>> data;
  Matriz2D(this.data) {
    if (data.isEmpty) throw ArgumentError('La matriz no puede estar vacía');
    final cols = data[0].length;
    if (cols == 0) throw ArgumentError('La matriz debe tener al menos una columna');
    for (final row in data) {
      if (row.length != cols) throw ArgumentError('Dimensiones inconsistentes en las filas');
    }
  }

  int get rows => data.length;
  int get cols => data[0].length;

  Matriz2D operator +(Matriz2D other) {
    if (rows != other.rows || cols != other.cols) {
      throw ArgumentError('Las matrices deben tener las mismas dimensiones para sumar');
    }
    final result = List.generate(rows, (i) => List<num>.filled(cols, 0));
    for (var i = 0; i < rows; i++) {
      for (var j = 0; j < cols; j++) {
        result[i][j] = data[i][j] + other.data[i][j];
      }
    }
    return Matriz2D(result);
  }

  Matriz2D operator *(num scalar) {
    final result = List.generate(rows, (i) => List<num>.filled(cols, 0));
    for (var i = 0; i < rows; i++) {
      for (var j = 0; j < cols; j++) {
        result[i][j] = data[i][j] * scalar;
      }
    }
    return Matriz2D(result);
  }

  Matriz2D transpuesta() {
    final result = List.generate(cols, (i) => List<num>.filled(rows, 0));
    for (var i = 0; i < rows; i++) {
      for (var j = 0; j < cols; j++) {
        result[j][i] = data[i][j];
      }
    }
    return Matriz2D(result);
  }

  List<num> diagonalPrincipal() {
    if (rows != cols) throw ArgumentError('Diagonal principal solo definida para matrices cuadradas');
    final diag = <num>[];
    for (var i = 0; i < rows; i++) diag.add(data[i][i]);
    return diag;
  }

  @override
  String toString() {
    final sb = StringBuffer();
    for (final row in data) {
      sb.writeln(row.map((e) => e.toString()).join('\t'));
    }
    return sb.toString();
  }
}

class Exercise7Screen extends StatefulWidget {
  const Exercise7Screen({super.key});

  @override
  State<Exercise7Screen> createState() => _Exercise7ScreenState();
}

class _Exercise7ScreenState extends State<Exercise7Screen> {
  final TextEditingController _matAController = TextEditingController();
  final TextEditingController _matBController = TextEditingController();
  final TextEditingController _scalarController = TextEditingController();

  Matriz2D? _matA;
  Matriz2D? _matB;
  String _resultadoTexto = '';
  String _fechaHora = '';

  Matriz2D? _parsear(String input) {
    final s = input.trim();
    if (s.isEmpty) return null;
    final rows = s.split(';').map((r) => r.trim()).where((r) => r.isNotEmpty).toList();
    if (rows.isEmpty) return null;
    final data = <List<num>>[];
    for (final row in rows) {
      final parts = row.split(RegExp(r'[,\s]+')).where((p) => p.trim().isNotEmpty).toList();
      final nums = <num>[];
      for (final p in parts) {
        final n = num.tryParse(p.trim());
        if (n == null) throw FormatException('Valor no numérico: "$p"');
        nums.add(n);
      }
      data.add(nums);
    }
    return Matriz2D(data);
  }

  void _setFechaHoraAhora() {
    final now = DateTime.now();
    _fechaHora = '${now.toLocal()}';
  }

  void _procesarParseA() {
    setState(() {
      try {
        _matA = _parsear(_matAController.text)!;
        _resultadoTexto = 'Matriz A cargada: ${_matA!.rows}x${_matA!.cols}';
        _setFechaHoraAhora();
      } catch (e) {
        _matA = null;
        _resultadoTexto = 'Error al parsear Matriz A: $e';
      }
    });
  }

  void _procesarParseB() {
    setState(() {
      try {
        _matB = _parsear(_matBController.text)!;
        _resultadoTexto = 'Matriz B cargada: ${_matB!.rows}x${_matB!.cols}';
        _setFechaHoraAhora();
      } catch (e) {
        _matB = null;
        _resultadoTexto = 'Error al parsear Matriz B: $e';
      }
    });
  }

  void _sumarAB() {
    setState(() {
      if (_matA == null || _matB == null) {
        _resultadoTexto = 'Carga ambas matrices primero.';
        return;
      }
      try {
        final res = _matA! + _matB!;
        _resultadoTexto = 'A + B =\n${res.toString()}';
        _setFechaHoraAhora();
      } catch (e) {
        _resultadoTexto = 'Error al sumar: $e';
      }
    });
  }

  void _multiplicarEscalar() {
    setState(() {
      if (_matA == null) {
        _resultadoTexto = 'Carga la Matriz A primero.';
        return;
      }
      final sText = _scalarController.text.trim();
      final s = num.tryParse(sText);
      if (s == null) {
        _resultadoTexto = 'Escalar inválido.';
        return;
      }
      final res = _matA! * s;
      _resultadoTexto = 'A * $s =\n${res.toString()}';
      _setFechaHoraAhora();
    });
  }

  void _transponerA() {
    setState(() {
      if (_matA == null) {
        _resultadoTexto = 'Carga la Matriz A primero.';
        return;
      }
      final res = _matA!.transpuesta();
      _resultadoTexto = 'Transpuesta de A =\n${res.toString()}';
      _setFechaHoraAhora();
    });
  }

  void _diagonalA() {
    setState(() {
      if (_matA == null) {
        _resultadoTexto = 'Carga la Matriz A primero.';
        return;
      }
      try {
        final diag = _matA!.diagonalPrincipal();
        _resultadoTexto = 'Diagonal principal de A = ${diag.join(', ')}';
        _setFechaHoraAhora();
      } catch (e) {
        _resultadoTexto = 'Error al obtener diagonal: $e';
      }
    });
  }

  void _limpiarTodo() {
    setState(() {
      _matAController.clear();
      _matBController.clear();
      _scalarController.clear();
      _matA = null;
      _matB = null;
      _resultadoTexto = '';
      _fechaHora = '';
    });
  }

  @override
  void dispose() {
    _matAController.dispose();
    _matBController.dispose();
    _scalarController.dispose();
    super.dispose();
  }

  Widget _previewMatriz(Matriz2D? m) {
    if (m == null) return const Text('— vacío —');
    final rows = m.data.map((r) => r.map((e) => e.toString()).join('  ')).join('\n');
    return SelectableText(rows);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 7 - Matriz2D y operadores'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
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
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.secondary,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Text(
                    'Panel matemático - Matriz2D',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _matAController,
                                maxLines: 3,
                                decoration: const InputDecoration(
                                  labelText: 'Matriz A (filas separadas por ;, elementos por , o espacio)',
                                  hintText: 'Ej: 1,2,3; 4,5,6',
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _procesarParseA,
                              child: const Text('Cargar A'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _matBController,
                                maxLines: 3,
                                decoration: const InputDecoration(
                                  labelText: 'Matriz B (opcional, para suma)',
                                  hintText: 'Ej: 1,2,3; 4,5,6',
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _procesarParseB,
                              child: const Text('Cargar B'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _scalarController,
                                decoration: const InputDecoration(
                                  labelText: 'Escalar (numero para multiplicar A)',
                                ),
                                keyboardType: TextInputType.number,
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _multiplicarEscalar,
                              child: const Text('A * escalar'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ElevatedButton(onPressed: _sumarAB, child: const Text('A + B')),
                            ElevatedButton(onPressed: _transponerA, child: const Text('transpuesta(A)')),
                            ElevatedButton(onPressed: _diagonalA, child: const Text('diagonal(A)')),
                            ElevatedButton(onPressed: _limpiarTodo, child: const Text('Limpiar')),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Vista previa A', style: TextStyle(fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                Expanded(child: SingleChildScrollView(child: _previewMatriz(_matA))),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Vista previa B', style: TextStyle(fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                Expanded(child: SingleChildScrollView(child: _previewMatriz(_matB))),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Resultado', style: TextStyle(fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurface)),
                        const SizedBox(height: 8),
                        SelectableText(_resultadoTexto.isEmpty ? '— sin operaciones —' : _resultadoTexto),
                        const SizedBox(height: 8),
                        if (_fechaHora.isNotEmpty)
                          Text('Fecha y hora del sistema: $_fechaHora', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                      ],
                    ),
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
