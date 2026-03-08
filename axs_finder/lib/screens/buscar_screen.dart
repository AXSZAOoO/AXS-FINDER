import 'dart:io';
import 'package:flutter/material.dart';
import '../services/database_service.dart';

class BuscarScreen extends StatefulWidget {
  const BuscarScreen({super.key});

  @override
  State<BuscarScreen> createState() => _BuscarScreenState();
}

class _BuscarScreenState extends State<BuscarScreen> {
  List<Map<String, dynamic>> resultados = [];
  final TextEditingController controller = TextEditingController();

  Future buscar(String texto) async {
    final db = DatabaseService();
    final data = await db.obtenerObjetos();

    setState(() {
      resultados = data
          .where(
            (obj) => obj["nombre"].toLowerCase().contains(texto.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Buscar Objeto")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: controller,

              decoration: const InputDecoration(
                labelText: "Buscar objeto",
                prefixIcon: Icon(Icons.search),
              ),

              onChanged: buscar,
            ),

            const SizedBox(height: 20),

            Expanded(
              child: resultados.isEmpty
                  ? const Center(child: Text("No hay resultados"))
                  : ListView.builder(
                      itemCount: resultados.length,

                      itemBuilder: (context, index) {
                        final obj = resultados[index];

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
                              "Habitación: ${obj["habitacion"]}\nLugar: ${obj["lugar"]}",
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
