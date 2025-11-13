import 'dart:ffi';
import 'dart:io';

void main() {
  print("veuillez saisir votre age : ");
  String? saisie = stdin.readLineSync();
  try {
    int age = int.parse(saisie!);
    print("Votre âge est $age");
  } on FormatException {
    print("Erreur!");
  } finally {
    print("fin d'operation");
  }
}
