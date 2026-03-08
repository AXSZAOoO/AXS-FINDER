import 'package:axs_finder/screens/lugares_screen.dart';
import 'package:flutter/material.dart';

class HabitacionesScreen extends StatelessWidget {
  const HabitacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Plano de la Casa")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            /// SALA
            Expanded(
              child: _habitacion(context, "Sala", "assets/images/sala.png"),
            ),

            Row(
              children: [
                /// COCINA
                Expanded(
                  child: _habitacion(
                    context,
                    "Cocina",
                    "assets/images/cocina.png",
                  ),
                ),

                /// BAÑO
                Expanded(
                  child: _habitacion(context, "Baño", "assets/images/baño.png"),
                ),
              ],
            ),

            /// DORMITORIO
            Expanded(
              child: _habitacion(
                context,
                "Dormitorio",
                "assets/images/dormitorio.png",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _habitacion(BuildContext context, String nombre, String imagen) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => LugaresScreen(habitacion: nombre)),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: const Color(0xff565656),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// IMAGEN
            SizedBox(height: 70, child: Image.asset(imagen)),

            const SizedBox(height: 10),

            Text(
              nombre,
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
