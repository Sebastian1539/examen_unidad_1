import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CatalogoPage extends StatefulWidget {
  const CatalogoPage({super.key});

  @override
  State<CatalogoPage> createState() => _CatalogoPageState();
}

class _CatalogoPageState extends State<CatalogoPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Variables separadas para cada pestaña
  String descripcionDamas = "";
  String descripcionCaballeros = "";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  // Función para leer archivo y guardar según pestaña
  Future<void> cargarDescripcion(String ruta, String tipo) async {
    String texto = await rootBundle.loadString(ruta);
    setState(() {
      if (tipo == "damas") {
        descripcionDamas = texto;
      } else {
        descripcionCaballeros = texto;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Damas"),
            Tab(text: "Caballeros"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // =======================
          // Pestaña Damas
          // =======================
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Imagen
                Expanded(
                  flex: 1,
                  child: Image.asset("assets/damas.png", height: 200),
                ),
                const SizedBox(width: 16),
                // Descripción
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () =>
                            cargarDescripcion("assets/damas.txt", "damas"),
                        child: const Text("Descripción"),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        descripcionDamas.isEmpty
                            ? "Presiona el botón para ver la descripción"
                            : descripcionDamas,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // =======================
          // Pestaña Caballeros
          // =======================
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Imagen
                Expanded(
                  flex: 1,
                  child: Image.asset("assets/caballeros.png", height: 200),
                ),
                const SizedBox(width: 16),
                // Descripción
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () => cargarDescripcion(
                            "assets/caballeros.txt", "caballeros"),
                        child: const Text("Descripción"),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        descripcionCaballeros.isEmpty
                            ? "Presiona el botón para ver la descripción"
                            : descripcionCaballeros,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // Botón para regresar a Inicio
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Regresar al inicio"),
        ),
      ),
    );
  }
}
