import 'package:flutter/material.dart';

class Exercise8Screen extends StatefulWidget {
  const Exercise8Screen({super.key});

  @override
  State<Exercise8Screen> createState() => _Exercise8ScreenState();
}

class _Exercise8ScreenState extends State<Exercise8Screen> {
  final TextEditingController _tituloController = TextEditingController();
  int _prioridadSeleccionada = 3;
  String _filtro = 'todas';
  List<Map<String, dynamic>> _tareas = [];

  void _agregarTarea() {
    final titulo = _tituloController.text.trim();
    if (titulo.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('El título no puede estar vacío')),
      );
      return;
    }
    setState(() {
      _tareas.add({
        'titulo': titulo,
        'prioridad': _prioridadSeleccionada,
        'estado': 'pendiente',
      });
      _tituloController.clear();
    });
  }

  void _marcarHecha(String titulo) {
    setState(() {
      for (var t in _tareas) {
        if (t['titulo'] == titulo) {
          t['estado'] = 'hecha';
          break;
        }
      }
    });
  }

  void _mostrarSoloPendientes(bool soloPendientes) {
    setState(() {
      _filtro = soloPendientes ? 'pendientes' : 'todas';
    });
  }

  void _ordenarPorPrioridadDesc() {
    setState(() {
      _tareas.sort((a, b) => (b['prioridad'] as int).compareTo(a['prioridad'] as int));
    });
  }

  List<Map<String, dynamic>> get _tareasMostradas {
    final lista = _tareas.where((t) => _filtro == 'todas' ? true : t['estado'] == 'pendiente').toList();
    lista.sort((a, b) => (b['prioridad'] as int).compareTo(a['prioridad'] as int));
    return lista;
  }

  @override
  void dispose() {
    _tituloController.dispose();
    super.dispose();
  }

  Widget _chipPrioridad(int p) {
    final colores = {
      1: Colors.green,
      2: Colors.lightGreen,
      3: Colors.amber,
      4: Colors.orange,
      5: Colors.red,
    };
    return Chip(
      backgroundColor: colores[p]!.withValues(alpha: 0.12),
      label: Text('P$p', style: TextStyle(color: colores[p]!.shade800)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 8 - Agenda de tareas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: Padding(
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
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.surface.withValues(alpha: 0.95),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Text(
                      'Agenda de tareas',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
                            controller: _tituloController,
                            decoration: const InputDecoration(
                              labelText: 'Título de la tarea',
                              prefixIcon: Icon(Icons.title),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<int>(
                                  initialValue: _prioridadSeleccionada,
                                  decoration: const InputDecoration(labelText: 'Prioridad'),
                                  items: List.generate(5, (i) => i + 1)
                                      .map((p) => DropdownMenuItem(value: p, child: Text('$p')))
                                      .toList(),
                                  onChanged: (v) => setState(() => _prioridadSeleccionada = v ?? 3),
                                ),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton.icon(
                                onPressed: _agregarTarea,
                                icon: const Icon(Icons.add),
                                label: const Text('Alta de tarea'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () => _mostrarSoloPendientes(false),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _filtro == 'todas' ? Theme.of(context).colorScheme.primary : Colors.grey.withValues(alpha: 0.12),
                                ),
                                child: const Text('Todas'),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () => _mostrarSoloPendientes(true),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _filtro == 'pendientes' ? Theme.of(context).colorScheme.primary : Colors.grey.withValues(alpha: 0.12),
                                ),
                                child: const Text('Pendientes'),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton.icon(
                                onPressed: _ordenarPorPrioridadDesc,
                                icon: const Icon(Icons.sort),
                                label: const Text('Ordenar por prioridad ↓'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: _tareas.isEmpty
                        ? Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.inbox, size: 40, color: Colors.grey),
                                  SizedBox(height: 8),
                                  Text('No hay tareas. Agrega una tarea para comenzar.'),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            itemCount: _tareasMostradas.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final t = _tareasMostradas[index];
                              final titulo = t['titulo'] as String;
                              final prioridad = t['prioridad'] as int;
                              final estado = t['estado'] as String;
                              return Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                child: ListTile(
                                  leading: _chipPrioridad(prioridad),
                                  title: Text(titulo),
                                  subtitle: Text('Estado: ${estado.toString().toUpperCase()}'),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (estado == 'pendiente')
                                        IconButton(
                                          onPressed: () => _marcarHecha(titulo),
                                          icon: const Icon(Icons.check_circle, color: Colors.green),
                                          tooltip: 'Marcar como hecha',
                                        ),
                                      PopupMenuButton<String>(
                                        onSelected: (v) {
                                          if (v == 'eliminar') {
                                            setState(() => _tareas.removeWhere((x) => x['titulo'] == titulo));
                                          } else if (v == 'editar') {
                                            _tituloController.text = titulo;
                                            _prioridadSeleccionada = prioridad;
                                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Modifica y pulsa "Alta de tarea" para guardar cambios (reemplaza la tarea anterior manualmente).')));
                                          }
                                        },
                                        itemBuilder: (ctx) => [
                                          const PopupMenuItem(value: 'editar', child: Text('Editar')),
                                          const PopupMenuItem(value: 'eliminar', child: Text('Eliminar')),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    color: Theme.of(context).colorScheme.surfaceVariant,
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Tareas totales: ${_tareas.length}'),
                          Text('Pendientes: ${_tareas.where((t) => t['estado'] == 'pendiente').length}'),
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
