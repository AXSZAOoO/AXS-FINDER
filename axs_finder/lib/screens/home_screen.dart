import 'package:flutter/material.dart';
import 'habitaciones_screen.dart';
import 'buscar_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("¿Dónde lo dejé?")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HabitacionesScreen()),
                );
              },
              child: Text("Guardar Objeto"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BuscarScreen()),
                );
              },
              child: Text("Buscar Objeto"),
            ),
          ],
        ),
      ),
    );
  }
}
