import 'dart:io';
import 'distancia.dart';
import 'total.dart';
import 'hipo.dart';
import 'farin.dart';

void main() {
  int opcion = 0;

  do {
    print("\n===== MENÚ =====");
    print("1. Distancia");
    print("2. Salario empleado");
    print("3. Hipotenusa Designada");
    print("4. Calcular Grados");
    print("5. Secuencia");
    print("6. Salir");

    // Validar menú
    while (true) {
      stdout.write("Seleccione una opción: ");
      opcion = int.tryParse(stdin.readLineSync() ?? "") ?? -1;

      if (opcion >= 1 && opcion <= 6) {
        break;
      }

      print("❌ Solo puede ingresar números del 1 al 6.");
    }

    switch (opcion) {
      case 1:
        double velocidad;
        double tiempo;

        while (true) {
          stdout.write("Ingrese velocidad: ");
          velocidad = double.tryParse(stdin.readLineSync() ?? "") ?? -1;

          if (velocidad >= 0) break;

          print("❌ Debe ingresar un número válido.");
        }

        while (true) {
          stdout.write("Ingrese tiempo: ");
          tiempo = double.tryParse(stdin.readLineSync() ?? "") ?? -1;

          if (tiempo >= 0) break;

          print("❌ Debe ingresar un número válido.");
        }

        print("La distancia es: ${distancia(velocidad, tiempo)}");
        break;

      case 2:
        stdout.write("Ingrese nombre: ");
        String nombre = stdin.readLineSync() ?? "";

        int horas;

        while (true) {
          stdout.write("Ingrese horas trabajadas: ");
          horas = int.tryParse(stdin.readLineSync() ?? "") ?? -1;

          if (horas >= 0) break;

          print("❌ Debe ingresar un número entero.");
        }

        double tarifa;

        while (true) {
          stdout.write("Ingrese tarifa por hora: ");
          tarifa = double.tryParse(stdin.readLineSync() ?? "") ?? -1;

          if (tarifa >= 0) break;

          print("❌ Debe ingresar un número válido.");
        }

        print("Nombre: $nombre");
        print("Salario: ${total(horas, tarifa)}");
        break;

      case 3:
        double a;
        double b;

        while (true) {
          stdout.write("Digite lado A: ");
          a = double.tryParse(stdin.readLineSync() ?? "") ?? -1;

          if (a >= 0) break;

          print("❌ Debe ingresar un número.");
        }

        while (true) {
          stdout.write("Digite lado B: ");
          b = double.tryParse(stdin.readLineSync() ?? "") ?? -1;

          if (b >= 0) break;

          print("❌ Debe ingresar un número.");
        }

        print("Hipotenusa: ${hipotenusa(a, b)}");
        break;

      case 4:
        int gradosC;

        while (true) {
          stdout.write("Ingrese grados Celsius: ");
          gradosC = int.tryParse(stdin.readLineSync() ?? "") ?? -1000;

          if (gradosC != -1000) break;

          print("Debe ingresar un número entero.");
        }

        print("Grados Fahrenheit: ${grados(gradosC)}");
        break;

      case 5:
        int a = 1;
        int b = 1;

        print(a);
        print(b);

        while (true) {
          int siguiente = a + b;

          if (siguiente > 100) break;

          print(siguiente);

          a = b;
          b = siguiente;
        }

        break;

      case 6:
        print("Gracias por usar el programa.");
        break;
    }
  } while (opcion != 6);
}