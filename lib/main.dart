import 'package:flutter/material.dart';

void main() => runApp(const MiAppParque());

class MiAppParque extends StatelessWidget {
  const MiAppParque({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Jardin de las maravillas', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.purple,
          centerTitle: true,
        ),
        body: const GridMenu(),
      ),
    );
  }
}

class GridMenu extends StatelessWidget {
  const GridMenu({super.key});

  // Lista de datos para las 14 tarjetas
  final List<Map<String, String>> items = const [
    {'titulo': 'Atraccion 1', 'sub': 'pertenece a atracciones vip', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/atraccion.jpeg'},
    {'titulo': 'Atraccion 2', 'sub': 'pertenece a atracciones vip', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/barco.jpg'},
    {'titulo': 'Atraccion 3', 'sub': 'pertenece a atracciones vip', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/carrusel.jpg'},
    {'titulo': 'Atraccion 4', 'sub': 'pertenece a atracciones basicas', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/mont.jfif'},
    {'titulo': 'Atraccion 5', 'sub': 'pertenece a atracciones basicas', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/rueda.jpg'},
    {'titulo': 'Atraccion 6', 'sub': 'pertenece a atracciones basicas', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/sillas.jpg'},
    {'titulo': 'Atraccion 7', 'sub': 'pertenece a atracciones basicas', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/tazas.jpg'},
    {'titulo': 'boleto vip', 'sub': 'este es el boleto vip', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/boleto.jfif'},
    {'titulo': 'boleto para niños', 'sub': 'este es el boleto para niños', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/bolnino.png'},
    {'titulo': 'pase anual', 'sub': 'este es el pase anual', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/paseanual.jfif'},
    {'titulo': 'boleto general', 'sub': 'este es el boleto general', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/boletogeneral.jpg'},
    {'titulo': 'hotdog', 'sub': 'se vende en el parque', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/hotdog.jfif'},
    {'titulo': 'nachos', 'sub': 'se vende en el parque', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/nachos.jfif'},
    {'titulo': 'algodon', 'sub': 'se vende en el parque', 'url': 'https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/algodon.jfif'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      // Controla las 2 columnas
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 280, // Ajusta el alto de cada celda
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              // Imagen desde GitHub
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.network(
                    items[index]['url']!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              // Textos y Estrellas
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(
                      items[index]['titulo']!,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.purple),
                    ),
                    Text(
                      items[index]['sub']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 12, color: Colors.deepPurpleAccent),
                    ),
                    const SizedBox(height: 5),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, size: 20, color: Colors.purpleAccent),
                        Icon(Icons.star, size: 20, color: Colors.purpleAccent),
                        Icon(Icons.star, size: 20, color: Colors.purpleAccent),
                        Icon(Icons.star, size: 20, color: Colors.purpleAccent),
                        Icon(Icons.star_border, size: 20, color: Colors.purpleAccent),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}