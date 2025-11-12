import 'package:flutter/material.dart';
import 'db/database_helper.dart';
import 'models/tarea.dart';

final dbHelper = DatabaseHelper();
final TextEditingController _controller = TextEditingController();
List<Tarea> tareas = [];

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SQLite Demo',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const TareaPage(),
    );
  }
}
class TareaPage extends StatefulWidget {
  const TareaPage({super.key});

  @override
  State<TareaPage> createState() => _TareaPageState();
}

class _TareaPageState extends State<TareaPage> {
@override
  void initState() {
    super.initState();
    _loadTareas();
  }

  Future<void> _loadTareas() async {
    final data = await   dbHelper.getTareas();
    setState(() {
      tareas = data;
    });
  }
Future<void> _addTarea() async {
    if (_controller.text.isEmpty) return;
    await dbHelper.insertTarea(Tarea(titulo: _controller.text));
    _controller.clear();
    _loadTareas();
  }
Future<void> _deleteTarea(int id) async {
    await dbHelper.deleteTarea(id);
    _loadTareas();
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Tareas')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Nueva tarea...',
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _addTarea,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tareas.length,
              itemBuilder: (_, i) {
                final tarea = tareas[i];
                return ListTile(
                  title: Text(tarea.titulo),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteTarea(tarea.id!),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }


}
