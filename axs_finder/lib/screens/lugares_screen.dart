import 'package:flutter/material.dart';
import 'objetos_screen.dart';

class LugaresScreen extends StatefulWidget {
  final String habitacion;

  const LugaresScreen({super.key, required this.habitacion});

  @override
  State<LugaresScreen> createState() => _LugaresScreenState();
}

class _LugaresScreenState extends State<LugaresScreen> {
  List<String> lugares = [];

  IconData obtenerIcono(String nombre) {
    String n = nombre.toLowerCase();

    if (n.contains("cajon")) return Icons.inventory_2;
    if (n.contains("refrigerador")) return Icons.kitchen;
    if (n.contains("estante")) return Icons.view_agenda;
    if (n.contains("armario")) return Icons.checkroom;
    if (n.contains("mesa")) return Icons.table_bar;
    if (n.contains("cama")) return Icons.bed;

    return Icons.place;
  }

  void agregarLugar(String nombre) {
    setState(() {
      lugares.add(nombre);
    });
  }

  void mostrarDialogo() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Nuevo Lugar"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: "Nombre del lugar"),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  agregarLugar(controller.text);
                }

                Navigator.pop(context);
              },
              child: const Text("Guardar"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.habitacion)),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xffee0e0e),
        onPressed: mostrarDialogo,
        child: const Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: lugares.length,

        itemBuilder: (context, index) {
          final lugar = lugares[index];

          return Card(
            color: const Color(0xff565656),

            child: ListTile(
              leading: Icon(
                obtenerIcono(lugar),
                color: const Color(0xfffd7b7b),
                size: 28,
              ),

              title: Text(
                lugar,
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),

              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ObjetosScreen(
                      lugar: lugar,
                      habitacion: widget.habitacion,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
