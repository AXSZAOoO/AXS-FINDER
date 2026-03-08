import 'dart:io';
import 'package:flutter/material.dart';
import '../services/database_service.dart';

class ObjetosScreen extends StatefulWidget {
  final String lugar;
  final String habitacion;

  const ObjetosScreen({
    super.key,
    required this.lugar,
    required this.habitacion,
  });

  @override
  State<ObjetosScreen> createState() => _ObjetosScreenState();
}

class _ObjetosScreenState extends State<ObjetosScreen> {
  List<Map<String, dynamic>> objetos = [];

  Future cargarObjetos() async {
    final db = DatabaseService();

    final data = await db.obtenerObjetos();

    setState(() {
      objetos = data
          .where(
            (obj) =>
                obj["lugar"] == widget.lugar &&
                obj["habitacion"] == widget.habitacion,
          )
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    cargarObjetos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.lugar)),

      body: objetos.isEmpty
          ? const Center(child: Text("No hay objetos"))
          : ListView.builder(
              itemCount: objetos.length,

              itemBuilder: (context, index) {
                final obj = objetos[index];

                return Card(
                  color: const Color(0xff565656),

                  child: ListTile(
                    leading: obj["imagen"] != ""
                        ? Image.file(
                            File(obj["imagen"]),
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          )
                        : const Icon(Icons.image),

                    title: Text(
                      obj["nombre"],
                      style: const TextStyle(color: Colors.white),
                    ),

                    subtitle: Text(
                      "Habitación: ${obj["habitacion"]}",
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
