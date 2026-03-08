import 'dart:io';
import 'package:flutter/material.dart';
import '../services/image_service.dart';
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

class AgregarObjetoScreen extends StatefulWidget {
  final String lugar;
  final String habitacion;

  const AgregarObjetoScreen({
    super.key,
    required this.lugar,
    required this.habitacion,
  });

  @override
  State<AgregarObjetoScreen> createState() => _AgregarObjetoScreenState();
}

class _AgregarObjetoScreenState extends State<AgregarObjetoScreen> {
  final TextEditingController nombreController = TextEditingController();

  File? imagen;

  final ImageService imageService = ImageService();

  Future seleccionarImagen() async {
    final img = await imageService.pickImage();

    if (img != null) {
      setState(() {
        imagen = img;
      });
    }
  }

  void guardarObjeto() async {
    if (nombreController.text.isEmpty) return;

    final db = DatabaseService();

    await db.insertarObjeto({
      "nombre": nombreController.text,
      "imagen": imagen?.path ?? "",
      "lugar": widget.lugar,
      "habitacion": widget.habitacion,
    });

    Navigator.pop(context as BuildContext);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nuevo Objeto")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Text(
              "Habitación: ${widget.habitacion}",
              style: const TextStyle(fontSize: 16),
            ),

            Text(
              "Lugar: ${widget.lugar}",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: "Nombre del objeto"),
            ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: seleccionarImagen,

              child: Container(
                height: 180,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: const Color(0xff565656),
                  borderRadius: BorderRadius.circular(15),
                ),

                child: imagen == null
                    ? const Center(
                        child: Icon(
                          Icons.camera_alt,
                          size: 50,
                          color: Colors.white,
                        ),
                      )
                    : Image.file(imagen!, fit: BoxFit.cover),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: guardarObjeto,

              child: const Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}
