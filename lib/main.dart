import 'package:flutter/material.dart';

// 1. Clase Productos con los atributos solicitados
class Producto {
  final String titulo;
  final String subtitulo;
  final String imgUrl;

  Producto({required this.titulo, required this.subtitulo, required this.imgUrl});
}

void main() => runApp(const PanaderiaApp());

class PanaderiaApp extends StatelessWidget {
  const PanaderiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF9F7F2)), // Fondo color crema
      home: const HomePanaderia(),
    );
  }
}

class HomePanaderia extends StatelessWidget {
  const HomePanaderia({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Lista de "diccionarios" (objetos Producto) - Ahora son 4
    final List<Producto> misProductos = [
      Producto(titulo: 'Francesa', subtitulo: 'Crujiente y tradicional', imgUrl: 'https://images.unsplash.com/photo-1597079910443-60c43fc4f729?w=400'),
      Producto(titulo: 'Mexicana', subtitulo: 'El sabor de nuestra tierra', imgUrl: 'https://cdn1.matadornetwork.com/blogs/2/2018/10/conchas-mexicanas-shutterstock_409664776.jpg'),
      Producto(titulo: 'Artesanal', subtitulo: 'Hecho a mano con amor', imgUrl: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400'),
      Producto(titulo: 'Integral', subtitulo: 'Saludable y nutritivo', imgUrl: 'https://images.unsplash.com/photo-1549931319-a545dcf3bc73?w=400'),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back, color: Colors.brown),
        title: const Text('Panaderia', style: TextStyle(color: Colors.brown, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      // 3. Columna principal con Scroll para que quepan las 4 filas
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        itemCount: misProductos.length,
        itemBuilder: (context, index) {
          final p = misProductos[index];
          return Container(
            // FIX: EdgeInsets.bottom does not exist. Use EdgeInsets.only(bottom: ...)
            margin: const EdgeInsets.only(bottom: 25), 
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black, width: 2), // Borde tipo dibujo
              boxShadow: const [
                BoxShadow(color: Colors.black26, offset: Offset(5, 5), blurRadius: 0) // Sombra sólida
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  // Título arriba (según tu boceto)
                  Text(p.titulo, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'serif')),
                  // Subtítulo (de tu petición original)
                  Text(p.subtitulo, style: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic)),
                  const SizedBox(height: 10),
                  // Imagen de la red abajo
                  Image.network(p.imgUrl, height: 100, fit: BoxFit.cover),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}