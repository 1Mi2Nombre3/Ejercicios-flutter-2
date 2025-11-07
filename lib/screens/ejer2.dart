import 'package:flutter/material.dart';

class Exercise2Screen extends StatefulWidget {
  const Exercise2Screen({super.key});

  @override
  State<Exercise2Screen> createState() => _Exercise2ScreenState();
}

class _Exercise2ScreenState extends State<Exercise2Screen> {
  final TextEditingController _dayController = TextEditingController();
  final TextEditingController _monthController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  String? _mensajeError;
  String? _resultadoTexto;

  @override
  void dispose() {
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  bool _esBisiesto(int year) {
    if (year % 400 == 0) return true;
    if (year % 100 == 0) return false;
    return year % 4 == 0;
  }

  int _diasDelMes(int month, int year) {
    const diasPorMes = <int>[31,28,31,30,31,30,31,31,30,31,30,31,
    ];
    if (month == 2 && _esBisiesto(year)) return 29;
    return diasPorMes[month - 1];
  }

  void _validarYCalcular() {
    setState(() {
      _mensajeError = null;
      _resultadoTexto = null;

      final dText = _dayController.text.trim();
      final mText = _monthController.text.trim();
      final yText = _yearController.text.trim();
      final nombre = _nameController.text.trim();

      if (dText.isEmpty || mText.isEmpty || yText.isEmpty) {
        _mensajeError = 'Por favor completa día, mes y año.';
        return;
      }

      final day = int.tryParse(dText);
      final month = int.tryParse(mText);
      final year = int.tryParse(yText);

      if (day == null || month == null || year == null) {
        _mensajeError = 'Día, mes y año deben ser números enteros.';
        return;
      }

      if (year <= 0) {
        _mensajeError = 'Año inválido. Debe ser mayor que 0.';
        return;
      }

      if (month < 1 || month > 12) {
        _mensajeError = 'Mes inválido. Debe estar entre 1 y 12.';
        return;
      }

      final diasMes = _diasDelMes(month, year);
      if (day < 1 || day > diasMes) {
        _mensajeError =
            'Día inválido para $month/$year. Este mes tiene $diasMes días.';
        return;
      }
      // Si llegamos acá, la fecha es válida
      int diaDelAnio = day;
      for (int m = 1; m < month; m++) {
        diaDelAnio += _diasDelMes(m, year);
      }

      final esB = _esBisiesto(year);
      final totalDias = esB ? 366 : 365;

      // Formateamos resultado
      final nombreMostrar = nombre.isNotEmpty ? nombre : '—';
      _resultadoTexto =
          'Fecha válida: $day/$month/$year\nDía del año: $diaDelAnio de $totalDias\nBisiesto: ${esB ? "Sí" : "No"}\nNombre/Iniciales: $nombreMostrar';
    });
  }

  void _limpiar() {
    setState(() {
      _dayController.clear();
      _monthController.clear();
      _yearController.clear();
      _nameController.clear();
      _mensajeError = null;
      _resultadoTexto = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 2 - Validación de fecha'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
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
                // Cabecera tipo calendario
                Row(
                  children: [
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).colorScheme.secondary,
                            Theme.of(context).colorScheme.primary,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.calendar_today,
                        size: 42,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Validador de fecha',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text('Introduce día, mes y año. Se considera año bisiesto.'),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 18),

                // Panel con inputs en estilo limpio
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        // inputs de fecha en fila
                        Row(
                          children: [
                            Flexible(
                              child: TextField(
                                controller: _dayController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Día',
                                  hintText: 'DD',
                                  prefixIcon: Icon(Icons.event),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: TextField(
                                controller: _monthController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Mes',
                                  hintText: 'MM',
                                  prefixIcon: Icon(Icons.date_range),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: TextField(
                                controller: _yearController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'Año',
                                  hintText: 'YYYY',
                                  prefixIcon: Icon(Icons.calendar_view_month),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _nameController,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Nombre o iniciales (se mostrará en el resultado)',
                            prefixIcon: Icon(Icons.person),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // botones
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _validarYCalcular,
                                icon: const Icon(Icons.check),
                                label: const Text('Validar y calcular'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _limpiar,
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey[300]),
                              child: const Icon(Icons.clear, color: Colors.black54),
                            ),
                          ],
                        ),

                        if (_mensajeError != null) ...[
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(Icons.error, color: Colors.redAccent),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _mensajeError!,
                                  style: const TextStyle(color: Colors.redAccent),
                                ),
                              ),
                            ],
                          ),
                        ]
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Resultado en tarjeta grande
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _resultadoTexto != null
                      ? Card(
                          key: const ValueKey('resultado'),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.check_circle_outline, size: 28),
                                    const SizedBox(width: 10),
                                    const Text('Resultado',
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600)),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _resultadoTexto!,
                                  style: const TextStyle(fontSize: 15),
                                ),
                                const SizedBox(height: 12),
                                // Mostrar fecha
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary
                                        .withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Fecha verificada: ${_dayController.text}/${_monthController.text}/${_yearController.text}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : Container(
                          key: const ValueKey('vacío'),
                          padding: const EdgeInsets.symmetric(vertical: 22),
                          alignment: Alignment.center,
                          child: Text(
                            'Aquí aparecerá el resultado una vez valides la fecha.',
                            style:
                                TextStyle(color: Colors.grey[700], fontSize: 14),
                            textAlign: TextAlign.center,
                          ),
                        ),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
