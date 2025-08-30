void main() {
  // Variables y constantes
  var nombre = 'Lugo';
  String curso = 'Flutter';
  final int anio = DateTime.now().year; // final = asignación una vez
  const double pi = 3.14159; // const = en tiempo de compilación

  // Print
  print('Hola $nombre, bienvenido a $curso ($anio)');
  print('Pi ≈ $pi');

  // Funciones
  int suma(int a, int b) => a + b; // función flecha
  String saluda(String quien, {bool emocion = false}) {
    return 'Hola, $quien${emocion ? '!!' : '.'}';
  }

  // Condicionales
  var x = 7;
  if (x.isOdd) {
    print('$x es impar');
  } else {
    print('$x es par');
  }

  // Bucles
  for (var i = 1; i <= 5; i++) {
    print('i = $i');
  }

  // Listas y mapas
  List<int> numeros = [1, 2, 3];
  numeros.add(4);
  print('Números: $numeros');

  Map<String, int> edades = {'Ana': 20, 'Luis': 22};
  edades['Maria'] = 21;
  print('Edades: $edades');

  // Clases
  var p = Persona('Ada', 30);
  p.saludar();

  // Llamadas a funciones
  print('2 + 3 = ${suma(2, 3)}');
  print(saluda('Mundo', emocion: true));
}

class Persona {
  final String nombre;
  int edad;
  Persona(this.nombre, this.edad);

  void saludar() => print('Soy $nombre y tengo $edad años');
}

//Crea la carpeta bin/ y pon allí tu archivo ejecutable.
//Ejecutar con dart directamente:
//'dart bin/practicas_01.dart' (pero tienes que entrar a la carpeta de tu desarrollo de app para correr)
//Otra forma de correr: 'dart run bin/practicas_02.dart'
