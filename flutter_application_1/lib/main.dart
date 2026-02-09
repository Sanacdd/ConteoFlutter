// Importa el paquete principal de Flutter para usar Material Design
import 'package:flutter/material.dart';

// Función principal: punto de inicio de la app
void main() {
  // Ejecuta la aplicación y carga el widget MyApp
  runApp(const MyApp());
}

// Widget principal de la aplicación (no cambia de estado)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Título de la aplicación
      title: 'Flutter',

      // Tema general de la app
      theme: ThemeData(
        // Define el esquema de colores usando un color base
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 132, 25, 11),
        ),
      ),

      // Pantalla principal de la aplicación
      home: const MyHomePage(title: 'Flutter'),
    );
  }
}

// Widget con estado (puede cambiar durante la ejecución)
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // Título que se mostrará en el AppBar
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// Clase que maneja el estado de MyHomePage
class _MyHomePageState extends State<MyHomePage> {

  // Variable contador que inicia en 0
  int _counter = 0;

  // Método para incrementar el contador
  void _incrementCounter() {
    setState(() {
      // Incrementa el valor del contador
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior de la app
      appBar: AppBar(
        // Color de fondo del AppBar según el tema
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        // Texto del AppBar
        title: Text(widget.title),
      ),

      // Cuerpo de la pantalla
      body: Center(
        child: Column(
          // Centra los elementos verticalmente
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            // Texto fijo
            const Text('Hola mundo tantas veces:'),

            // Muestra el valor del contador
            Text(
              '$_counter',
              // Estilo de texto grande
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),

      // Botón flotante
      floatingActionButton: FloatingActionButton(
        // Acción al presionar el botón
        onPressed: _incrementCounter,

        // Texto de ayuda
        tooltip: 'Increment',

        // Ícono del botón
        child: const Icon(Icons.add),
      ),
    );
  }
}
