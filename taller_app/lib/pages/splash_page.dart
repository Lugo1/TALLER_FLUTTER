import 'dart:async'; // Permite usar Timer y Future para manejar tiempos/esperas
import 'package:flutter/material.dart'; // Librería principal para construir la interfaz en Flutter
import 'home_page.dart'; // Importamos la página HomePage a la que se redirigirá después del splash

// 🌟 Clase principal que define la pantalla de carga (Splash Screen)
class SplashPage extends StatefulWidget {
  //extends StatefulWidget:Le dice a Flutter que SplashPage es un widget con estado (es dinámica).
  const SplashPage({super.key});
  //Este es el constructor de la clase. 'super.key': es para identificar el widget en el árbol de widgets

  @override //@override es una anotación
  State<SplashPage> createState() => _SplashPageState();
  //método clave para los StatefulWidget. Cuando Flutter necesita construir la pantalla SplashPage, llama a este método createState().
  //En este caso, devuelve una instancia de _SplashPageState.
}

// 🔄 Estado de la pantalla Splash
class _SplashPageState extends State<SplashPage> {
  double _opacity = 0.0; // Controla la opacidad (transparencia del contenido)
  double _scale = 0.8; // Controla el tamaño (escala inicial más pequeña)

  @override
  void initState() {
    super.initState();

    // 🔄 Animación inicial: después de 300 ms, aumenta opacidad y escala (efecto de aparecer con zoom)
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _opacity = 1.0; // Totalmente visible
        _scale = 1.0; // Escala normal
      });
    });

    // ⏳ Después de 6 segundos pasamos automáticamente a la HomePage
    Timer(const Duration(seconds: 6), () {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade700, // 🎨 Fondo azul de la pantalla
      body: Center(
        // 🌀 Animación de opacidad: el contenido aparece poco a poco
        child: AnimatedOpacity(
          opacity: _opacity,
          duration: const Duration(seconds: 2),
          child: AnimatedScale(
            scale: _scale, // 🌀 Animación de escala (zoom)
            duration: const Duration(seconds: 2),
            curve: Curves.easeInOut, // Animación suave
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 🛒 Ícono principal (logo de carrito)
                Icon(Icons.shopping_cart, size: 100, color: Colors.white),

                const SizedBox(height: 20),

                // 📌 Texto del nombre de la app
                const Text(
                  "Market Pontificia",
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 40),

                // 📊 Barra de carga animada
                SizedBox(
                  width: 200,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      10,
                    ), // Bordes redondeados
                    child: LinearProgressIndicator(
                      minHeight: 6, // Grosor de la barra
                      backgroundColor: Colors.white.withOpacity(
                        0.3,
                      ), // Color de fondo tenue
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ), // Barra blanca
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
