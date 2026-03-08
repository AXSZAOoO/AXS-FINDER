import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'axs_finder.db');

    return await openDatabase(
      path,
      version: 1,

      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE objetos(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT,
          imagen TEXT,
          lugar TEXT,
          habitacion TEXT
        )
        ''');
      },
    );
  }

  Future<int> insertarObjeto(Map<String, dynamic> objeto) async {
    final db = await database;

    return await db.insert(
      "objetos",
      objeto,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> obtenerObjetos() async {
    final db = await database;

    return await db.query("objetos");
  }
}
