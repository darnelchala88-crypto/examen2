
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/persona.dart';

class DatabaseHelper {

  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {

    if (_database != null) return _database!;

    _database = await _initDB('personas.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {

    await db.execute('''
    CREATE TABLE personas(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nombre TEXT,
      apellido TEXT,
      cedula TEXT,
      edad INTEGER,
      ciudad TEXT
    )
    ''');
  }

  Future<int> insertPersona(Persona persona) async {

    final db = await instance.database;
    return await db.insert('personas', persona.toMap());
  }

  Future<List<Map<String, dynamic>>> getPersonas() async {

    final db = await instance.database;
    return await db.query('personas');
  }

  Future<int> deletePersona(int id) async {

    final db = await instance.database;

    return await db.delete(
      'personas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
