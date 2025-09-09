import 'package:flutter/material.dart';
import 'catalogo.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inicio")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Bienvenido a mi catalogo virtual",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navega al catálogo
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CatalogoPage()),
                );
              },
              child: const Text("Ingresar"),
            )
          ],
        ),
      ),
    );
  }
}
