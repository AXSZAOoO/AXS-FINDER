import 'package:axs_finder/screens/lugares_screen.dart';
import 'package:flutter/material.dart';

class RoomsScreen extends StatelessWidget {
  const RoomsScreen({super.key});

  final List<Map<String, String>> rooms = const [
    {"name": "Sala", "image": "assets/images/sala.png"},
    {"name": "Cocina", "image": "assets/images/cocina.png"},
    {"name": "Baño", "image": "assets/images/bano.png"},
    {"name": "Dormitorio", "image": "assets/images/dormitorio.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Habitaciones")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: rooms.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),

          itemBuilder: (context, index) {
            final room = rooms[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LugaresScreen(habitacion: room["name"]!),
                  ),
                );
              },

              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xff565656),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// IMAGEN
                    SizedBox(height: 70, child: Image.asset(room["image"]!)),

                    const SizedBox(height: 10),

                    Text(
                      room["name"]!,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
