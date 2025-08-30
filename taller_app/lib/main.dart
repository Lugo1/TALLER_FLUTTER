import 'package:flutter/material.dart'; //importan las bibliotecas necesarias. material.dart es la principal, tiene los widgets de la IU de Material Design.
import 'pages/splash_page.dart';
import 'theme/app_theme.dart';

// 📌 Punto de entrada principal de toda aplicación Flutter
void main() {
  //void: "vacío" o "nulo", una función o método no devuelve ningún valor.
  // runApp() recibe un widget raíz y lo ejecuta en la pantalla.
  // En este caso, el widget raíz es MyApp.
  runApp(const MyApp());
}

// 📌 Definición de la clase MyApp
// MyApp extiende de StatelessWidget → significa que este widget
// no cambia su estado interno, solo construye la interfaz.
class MyApp extends StatelessWidget {
  // Constructor de MyApp, con la opción de recibir una "key" (buena práctica en Flutter).
  const MyApp({super.key});
  //'super.key': es para identificar el widget en el árbol de widgets

  // 📌 Método obligatorio en todo widget → build()
  // Aquí se define la estructura de la interfaz que mostrará MyApp.
  @override //@override es una anotación (un tipo de metadato) que se coloca encima de un método.
  Widget build(BuildContext context) {
    return MaterialApp(
      // Quita la franja roja de "DEBUG" que aparece por defecto en el simulador/emulador.
      debugShowCheckedModeBanner: false,

      // Título de la aplicación (lo usa el sistema operativo en segundo plano).
      title: 'Gestión de Productos',

      // Definición del tema visual (colores, estilos, tipografía, etc.).
      // Aquí se usa un tema predefinido llamado AppTheme.lightTheme.
      theme: AppTheme.lightTheme,
      // 🌞 Tema claro:'lightTheme' ... // 🌙 Tema oscuro:'darkTheme'
      // Widget principal que se muestra al abrir la aplicación.
      // Normalmente es una pantalla de carga (SplashPage) o una pantalla inicial.
      home: const SplashPage(),

      // 📌 Ruta inicial de navegación dentro de la app.
      // Esto sirve para gestionar múltiples pantallas con rutas (ej: /home, /login, etc.)
      initialRoute: '/home',
    );
  }
}

/*
lib/
│── main.dart              # Punto de entrada de la app
│
├── models/                # Solo las clases de datos
│   └── product.dart
│
├── pages/                 # Pantallas principales
│   ├── home_page.dart     # Página principal con 4 botones
│   ├── products_page.dart # Gestión de productos
│   └── cart_page.dart     # Carrito de compras
│
├── widgets/               # Widgets reutilizables
│   └── product_card.dart  # Tarjeta individual de producto
│
└── services/              # Lógica de negocio / "controladores"
    └── product_service.dart */
