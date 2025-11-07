import 'package:flutter/material.dart';

class Exercise10Screen extends StatefulWidget {
  const Exercise10Screen({super.key});

  @override
  State<Exercise10Screen> createState() => _Exercise10ScreenState();
}
class _Exercise10ScreenState extends State<Exercise10Screen> {
  final TextEditingController _inputController = TextEditingController();
  final String _secretWord = 'computadoraJhonatan';
  late Set<String> _guessed;
  late Set<String> _wrong;
  int _lives = 6;
  String _message = '';
  bool _won = false;
  bool _lost = false;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _resetGame() {
    _guessed = <String>{};
    _wrong = <String>{};
    _lives = 6;
    _message = 'Adivina la palabra letra a letra.';
    _won = false;
    _lost = false;
    _inputController.clear();
    setState(() {});
  }

  String _buildProgress() {
    final buffer = StringBuffer();
    for (var ch in _secretWord.runes.map((r) => String.fromCharCode(r))) {
      final lower = ch.toLowerCase();
      if (lower == ' ' || _guessed.contains(lower)) {
        buffer.write(ch);
      } else {
        buffer.write('_');
      }
      buffer.write(' ');
    }
    return buffer.toString().trim();
  }

  void _tryLetter(String input) {
    if (_won || _lost) return;
    if (input.isEmpty) {
      setState(() => _message = 'Ingresa una letra.');
      return;
    }
    final letter = input[0].toLowerCase();
    final regex = RegExp(r'^[a-zñáéíóúü]$', caseSensitive: false);
    if (!regex.hasMatch(letter)) {
      setState(() => _message = 'Ingresa una letra válida (a-z).');
      return;
    }
    if (_guessed.contains(letter) || _wrong.contains(letter)) {
      setState(() => _message = 'Ya probaste la letra "$letter".');
      return;
    }
    final secretLower = _secretWord.toLowerCase();
    if (secretLower.contains(letter)) {
      setState(() {
        _guessed.add(letter);
        _message = '¡Bien! la letra "$letter" está en la palabra.';
        if (!_buildProgress().contains('_')) {
          _won = true;
          _message = '¡Felicidades! Has descubierto la palabra.';
        }
      });
    } else {
      setState(() {
        _wrong.add(letter);
        _lives--;
        if (_lives <= 0) {
          _lost = true;
          _message = 'Te quedaste sin vidas. La palabra era: $_secretWord';
        } else {
          _message = 'La letra "$letter" no está. Vidas restantes: $_lives';
        }
      });
    }
    _inputController.clear();
  }

  Widget _buildHangmanFigure() {
    final parts = 6 - _lives;
    return SizedBox(
      height: 140,
      child: CustomPaint(painter: _HangmanPainter(parts), child: Container()),
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = _buildProgress();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 10 - Ahorcado'),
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
                          Theme.of(
                            context,
                          ).colorScheme.surface.withValues(alpha: 0.96),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    child: const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Juego del ahorcado\nAdivina la palabra letra por letra.',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          _buildHangmanFigure(),
                          const SizedBox(height: 8),
                          Text(
                            progress,
                            style: const TextStyle(
                              letterSpacing: 2.0,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _inputController,
                                  textCapitalization:
                                      TextCapitalization.characters,
                                  decoration: InputDecoration(
                                    labelText: _won || _lost
                                        ? 'Juego terminado'
                                        : 'Ingresa una letra',
                                    prefixIcon: const Icon(Icons.keyboard),
                                  ),
                                  enabled: !_won && !_lost,
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton.icon(
                                onPressed: (!_won && !_lost)
                                    ? () => _tryLetter(_inputController.text)
                                    : null,
                                icon: const Icon(Icons.send),
                                label: const Text('Probar'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: _resetGame,
                            icon: const Icon(Icons.replay),
                            label: const Text('Reiniciar'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Intentos fallidos (${_wrong.length})  vidas: $_lives',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            children: _wrong
                                .map((c) => Chip(label: Text(c.toUpperCase())))
                                .toList(),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _message,
                            style: TextStyle(
                              color: _won
                                  ? Colors.green.shade700
                                  : (_lost
                                        ? Colors.red.shade700
                                        : Colors.black87),
                            ),
                          ),
                        ],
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

class _HangmanPainter extends CustomPainter {
  final int parts;
  _HangmanPainter(this.parts);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black87
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final baseY = size.height - 10;
    final baseLeft = size.width * 0.1;
    final baseRight = size.width * 0.9;

    canvas.drawLine(Offset(baseLeft, baseY), Offset(baseRight, baseY), paint);

    if (parts > 0) {
      canvas.drawLine(
        Offset(baseLeft + 30, baseY),
        Offset(baseLeft + 30, 10),
        paint,
      );
    }
    if (parts > 1) {
      canvas.drawLine(
        Offset(baseLeft + 30, 10),
        Offset(baseLeft + size.width * 0.55, 10),
        paint,
      );
    }
    if (parts > 2) {
      canvas.drawLine(
        Offset(baseLeft + size.width * 0.55, 10),
        Offset(baseLeft + size.width * 0.55, 40),
        paint,
      );
    }
    if (parts > 3) {
      canvas.drawCircle(Offset(baseLeft + size.width * 0.55, 60), 20, paint);
    }
    if (parts > 4) {
      canvas.drawLine(
        Offset(baseLeft + size.width * 0.55, 80),
        Offset(baseLeft + size.width * 0.55, 110),
        paint,
      );
    }
    if (parts > 5) {
      canvas.drawLine(
        Offset(baseLeft + size.width * 0.55, 90),
        Offset(baseLeft + size.width * 0.55 - 25, 75),
        paint,
      );
      canvas.drawLine(
        Offset(baseLeft + size.width * 0.55, 90),
        Offset(baseLeft + size.width * 0.55 + 25, 75),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HangmanPainter oldDelegate) {
    return oldDelegate.parts != parts;
  }
}
