import 'package:flutter/material.dart';

class Exercise5Screen extends StatefulWidget {
  const Exercise5Screen({super.key});

  @override
  State<Exercise5Screen> createState() => _Exercise5ScreenState();
}

class Producto {
  final String codigo;
  final String nombre;
  final double precio;
  int vendidos;
  Producto({
    required this.codigo,
    required this.nombre,
    required this.precio,
    this.vendidos = 0,
  });

  double get total => vendidos * precio;
}

class _Exercise5ScreenState extends State<Exercise5Screen> {
  final TextEditingController _codigoController = TextEditingController();
  final TextEditingController _cantidadController = TextEditingController();

  final List<Producto> _productos = [
    Producto(codigo: 'P001', nombre: 'Teclado_Jhonatan', precio: 120.0),
    Producto(codigo: 'P002', nombre: 'Mouse_Jhonatan', precio: 75.0),
    Producto(codigo: 'P003', nombre: 'Monitor_Jhonatan', precio: 980.0),
    Producto(codigo: 'P004', nombre: 'Auriculares_Jhonatan', precio: 150.0),
    Producto(codigo: 'P005', nombre: 'Alfombrilla_Jhonatan', precio: 60.0),
  ];

  double _totalVendido = 0.0;
  String _mensaje = '';

  void _registrarVenta() {
    setState(() {
      final codigo = _codigoController.text.trim();
      final cantidadText = _cantidadController.text.trim();

      if (codigo.isEmpty || cantidadText.isEmpty) {
        _mensaje = 'Debe ingresar código y cantidad.';
        return;
      }

      final cantidad = int.tryParse(cantidadText);
      if (cantidad == null || cantidad <= 0) {
        _mensaje = 'Cantidad inválida.';
        return;
      }

      final producto = _productos.firstWhere(
        (p) => p.codigo.toUpperCase() == codigo.toUpperCase(),
        orElse: () => Producto(codigo: '', nombre: '', precio: 0),
      );

      if (producto.codigo.isEmpty) {
        _mensaje = 'No existe un producto con ese código.';
        return;
      }

      producto.vendidos += cantidad;
      _calcularTotales();
      _mensaje = 'Venta registrada correctamente.';
      _codigoController.clear();
      _cantidadController.clear();
    });
  }

  void _calcularTotales() {
    _totalVendido = 0.0;
    for (final p in _productos) {
      _totalVendido += p.total;
    }
  }

  List<Producto> get _masVendidos {
    if (_productos.every((p) => p.vendidos == 0)) return [];
    final maxVendidos = _productos.map((p) => p.vendidos).reduce((a, b) => a > b ? a : b);
    return _productos.where((p) => p.vendidos == maxVendidos && maxVendidos > 0).toList();
  }

  @override
  void dispose() {
    _codigoController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 5 - Clase Producto y Ventas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surface.withValues(alpha: 0.97),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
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
                  colors: [Colors.green.shade600, Colors.teal.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Catálogo de productos y registro de ventas',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextField(
                      controller: _codigoController,
                      decoration: const InputDecoration(
                        labelText: 'Código del producto (ej: P001)',
                        prefixIcon: Icon(Icons.qr_code_2),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _cantidadController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Cantidad',
                        prefixIcon: Icon(Icons.numbers),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _registrarVenta,
                            icon: const Icon(Icons.add_shopping_cart),
                            label: const Text('Registrar venta'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _codigoController.clear();
                              _cantidadController.clear();
                              _mensaje = '';
                            });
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
                itemCount: _productos.length,
                itemBuilder: (context, index) {
                  final p = _productos[index];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green.withValues(alpha: 0.15),
                        child: Text(p.codigo.substring(1)),
                      ),
                      title: Text(p.nombre),
                      subtitle: Text('Precio: ${p.precio.toStringAsFixed(2)} Bs'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Vendidos: ${p.vendidos}',
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text('Total: ${p.total.toStringAsFixed(2)}'),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: Colors.green.shade50,
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Resumen de ventas',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text('Total vendido: ${_totalVendido.toStringAsFixed(2)} Bs'),
                    if (_masVendidos.isNotEmpty)
                      Text(
                        'Producto(s) más vendido(s): ${_masVendidos.map((p) => p.nombre).join(', ')}',
                      )
                    else
                      const Text('Aún no se registraron ventas.'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
