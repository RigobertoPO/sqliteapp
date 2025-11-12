import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';  
import '../models/tarea.dart';
class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }
  Future<Database> _initDatabase() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'tareas.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }
  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tareas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL
      )
    ''');
  }
  Future<int> insertTarea(Tarea tarea) async {
    final dbClient = await db;
    return await dbClient.insert('tareas', tarea.toMap());
  }
  Future<List<Tarea>> getTareas() async {
    final dbClient = await db;
    final List<Map<String, dynamic>> maps = await dbClient.query('tareas');
    return List.generate(maps.length, (i) {
      return Tarea.fromMap(maps[i]);
    });
  }
  Future<int> deleteTarea(int id) async {
    final dbClient = await db;
    return await dbClient.delete('tareas', where: 'id = ?', whereArgs: [id]);
  }
}