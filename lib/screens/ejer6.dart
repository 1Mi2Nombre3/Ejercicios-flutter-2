import 'package:flutter/material.dart';

abstract class Empleado {
  String nombre;
  double salarioBase;
  String area;
  String identificacion;

  Empleado({
    required this.nombre,
    required this.salarioBase,
    required this.area,
    required this.identificacion,
  });

  double salarioNeto();
}

class Docente extends Empleado {
  int horasExtra;
  double pagoPorHora;

  Docente({
    required super.nombre,
    required super.salarioBase,
    required super.area,
    required super.identificacion,
    required this.horasExtra,
    required this.pagoPorHora,
  });

  @override
  double salarioNeto() => salarioBase + (horasExtra * pagoPorHora);
}

class Administrativo extends Empleado {
  double bono;

  Administrativo({
    required super.nombre,
    required super.salarioBase,
    required super.area,
    required super.identificacion,
    required this.bono,
  });

  @override
  double salarioNeto() => salarioBase + bono;
}

class Exercise6Screen extends StatefulWidget {
  const Exercise6Screen({super.key});

  @override
  State<Exercise6Screen> createState() => _Exercise6ScreenState();
}

class _Exercise6ScreenState extends State<Exercise6Screen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Docente> _docentes = [];
  final List<Administrativo> _administrativos = [];

  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _salarioBaseController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _horasController = TextEditingController();
  final TextEditingController _pagoHoraController = TextEditingController();
  final TextEditingController _bonoController = TextEditingController();

  String _mensaje = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _agregarEmpleado(bool esDocente) {
    setState(() {
      final nombre = _nombreController.text.trim();
      final salarioBase = double.tryParse(_salarioBaseController.text.trim());
      final area = _areaController.text.trim();
      final id = _idController.text.trim();

      if (nombre.isEmpty || salarioBase == null || area.isEmpty || id.isEmpty) {
        _mensaje = 'Complete todos los campos básicos.';
        return;
      }

      if (esDocente) {
        final horas = int.tryParse(_horasController.text.trim()) ?? 0;
        final pago = double.tryParse(_pagoHoraController.text.trim()) ?? 0;
        _docentes.add(Docente(
          nombre: nombre,
          salarioBase: salarioBase,
          area: area,
          identificacion: id,
          horasExtra: horas,
          pagoPorHora: pago,
        ));
        _mensaje = 'Docente agregado correctamente.';
      } else {
        final bono = double.tryParse(_bonoController.text.trim()) ?? 0;
        _administrativos.add(Administrativo(
          nombre: nombre,
          salarioBase: salarioBase,
          area: area,
          identificacion: id,
          bono: bono,
        ));
        _mensaje = 'Administrativo agregado correctamente.';
      }

      _nombreController.clear();
      _salarioBaseController.clear();
      _areaController.clear();
      _idController.clear();
      _horasController.clear();
      _pagoHoraController.clear();
      _bonoController.clear();
    });
  }

  double _promedioDocentes() {
    if (_docentes.isEmpty) return 0;
    return _docentes.map((d) => d.salarioNeto()).reduce((a, b) => a + b) /
        _docentes.length;
  }

  double _promedioAdministrativos() {
    if (_administrativos.isEmpty) return 0;
    return _administrativos
            .map((a) => a.salarioNeto())
            .reduce((x, y) => x + y) /
        _administrativos.length;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nombreController.dispose();
    _salarioBaseController.dispose();
    _areaController.dispose();
    _idController.dispose();
    _horasController.dispose();
    _pagoHoraController.dispose();
    _bonoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 6 - Herencia de Empleados'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Docentes', icon: Icon(Icons.school)),
            Tab(text: 'Administrativos', icon: Icon(Icons.business_center)),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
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
            const SizedBox(height: 6),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildDocentesTab(context),
                  _buildAdministrativosTab(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocentesTab(BuildContext context) {
    return _buildEmpleadoForm(
      context,
      esDocente: true,
      empleados: _docentes,
      promedio: _promedioDocentes(),
    );
  }

  Widget _buildAdministrativosTab(BuildContext context) {
    return _buildEmpleadoForm(
      context,
      esDocente: false,
      empleados: _administrativos,
      promedio: _promedioAdministrativos(),
    );
  }

  Widget _buildEmpleadoForm(
    BuildContext context, {
    required bool esDocente,
    required List empleados,
    required double promedio,
  }) {
    return Container(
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
      child: Column(
        children: [
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  TextField(
                    controller: _nombreController,
                    decoration: const InputDecoration(
                      labelText: 'Nombre',
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _salarioBaseController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Salario base',
                      prefixIcon: Icon(Icons.attach_money),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _areaController,
                    decoration: const InputDecoration(
                      labelText: 'Área',
                      prefixIcon: Icon(Icons.workspaces_outline),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _idController,
                    decoration: const InputDecoration(
                      labelText: 'Identificación',
                      prefixIcon: Icon(Icons.badge_outlined),
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (esDocente) ...[
                    TextField(
                      controller: _horasController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Horas extra',
                        prefixIcon: Icon(Icons.timer),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _pagoHoraController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Pago por hora extra',
                        prefixIcon: Icon(Icons.paid_outlined),
                      ),
                    ),
                  ] else ...[
                    TextField(
                      controller: _bonoController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Bono fijo',
                        prefixIcon: Icon(Icons.card_giftcard),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _agregarEmpleado(esDocente),
                          icon: const Icon(Icons.person_add),
                          label: Text(esDocente
                              ? 'Agregar Docente'
                              : 'Agregar Administrativo'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          _nombreController.clear();
                          _salarioBaseController.clear();
                          _areaController.clear();
                          _idController.clear();
                          _horasController.clear();
                          _pagoHoraController.clear();
                          _bonoController.clear();
                          setState(() => _mensaje = '');
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.withValues(alpha: 0.2)),
                        child: const Icon(Icons.clear, color: Colors.black54),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _mensaje,
                    style: TextStyle(
                      color: _mensaje.contains('correctamente')
                          ? Colors.green.shade700
                          : Colors.red.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: empleados.length,
              itemBuilder: (context, index) {
                final e = empleados[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.withValues(alpha: 0.15),
                      child: Text('${index + 1}'),
                    ),
                    title: Text(e.nombre),
                    subtitle: Text(
                        '${e.area} — Base: ${e.salarioBase.toStringAsFixed(2)} Bs'),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Neto: ${e.salarioNeto().toStringAsFixed(2)} Bs',
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: Colors.blue.shade50,
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Promedio de salario neto:',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  Text('${promedio.toStringAsFixed(2)} Bs'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}