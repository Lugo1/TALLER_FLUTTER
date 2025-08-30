import 'dart:io';

void main() {
  print("=== PRÁCTICAS BÁSICAS EN DART ===\n");

  // =======================
  // 1) VARIABLES Y CONSTANTES
  // =======================
  print("1) VARIABLES Y CONSTANTES");
  var nombre = "Lugo";
  int edad = 25;
  final double pi = 3.1416; // final = valor asignado una vez
  const String curso = "Flutter"; // const = valor en tiempo de compilación

  print("Hola, soy $nombre y tengo $edad años");
  print("Constante pi = $pi");
  print("Curso: $curso\n");

  // =======================
  // 2) FUNCIONES
  // =======================
  print("2) FUNCIONES");
  print("Suma 3 + 5 = ${suma(3, 5)}");
  print(saludar("Ana"));
  print("");

  // =======================
  // 3) CONDICIONALES
  // =======================
  print("3) CONDICIONALES");
  int numero = 7;

  if (numero.isEven) {
    print("$numero es par");
  } else {
    print("$numero es impar");
  }

  String clima = "lluvia";
  switch (clima) {
    case "sol":
      print("Sal a pasear 🌞");
      break;
    case "lluvia":
      print("Lleva paraguas ☔");
      break;
    default:
      print("Clima desconocido 🤔");
  }
  print("");

  // =======================
  // 4) BUCLES
  // =======================
  print("4) BUCLES");
  // For clásico
  for (int i = 1; i <= 5; i++) {
    print("Número: $i");
  }

  // While
  int j = 3;
  while (j > 0) {
    print("Cuenta regresiva: $j");
    j--;
  }

  // For-in (recorre listas)
  for (var fruta in ["manzana", "pera", "uva"]) {
    print("Fruta: $fruta");
  }
  print("");

  // =======================
  // 5) LISTAS
  // =======================
  print("5) LISTAS");
  List<int> numeros = [1, 2, 3];
  numeros.add(4);

  print("Lista completa: $numeros");
  print("Primer número: ${numeros[0]}");

  // Filtrar pares
  var pares = numeros.where((n) => n.isEven).toList();
  print("Números pares: $pares\n");

  // =======================
  // 6) MAPAS
  // =======================
  print("6) MAPAS");
  Map<String, int> edades = {"Ana": 20, "Luis": 22};

  edades["Maria"] = 25;

  print("Mapa: $edades");
  print("Edad de Ana: ${edades["Ana"]}");

  // Recorrer mapa
  edades.forEach((nombre, edad) {
    print("$nombre tiene $edad años");
  });
  print("");

  // =======================
  // 7) CLASES
  // =======================
  print("7) CLASES");
  var persona = Persona("Carlos", 30);
  persona.saludar();
  print("");

  // =======================
  // 8) INPUT (entrada de usuario)
  // =======================
  print("8) INPUT (Entrada de usuario)");
  stdout.write("¿Cuál es tu nombre?: ");
  String? inputNombre = stdin.readLineSync();
  print("Hola, $inputNombre 👋");
}

// =======================
// FUNCIONES AUXILIARES
// =======================

// Suma dos enteros
int suma(int a, int b) {
  return a + b;
}

// Función flecha que devuelve saludo
String saludar(String nombre) => "Hola $nombre 👋";

// =======================
// CLASES
// =======================
class Persona {
  String nombre;
  int edad;

  Persona(this.nombre, this.edad);

  void saludar() {
    print("Hola, soy $nombre y tengo $edad años");
  }
}

//Crea la carpeta bin/ y pon allí tu archivo ejecutable.
//Ejecutar con dart directamente:
//'dart bin/practicas_01.dart' (pero tienes que entrar a la carpeta de tu desarrollo de app para correr)
//Otra forma de correr: 'dart run bin/practicas_02.dart'
