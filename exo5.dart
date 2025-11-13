import 'dart:io';

class NombreNegatifException implements Exception {
  String message;
  NombreNegatifException(this.message);

  @override
  String toString() => "NombreNegatifException: $message";
}

void main() {
  print("Veuillez saisir un nombre : ");
  String? saisie = stdin.readLineSync();

  try {
    int nombre = int.parse(saisie!);

    if (nombre < 0) {
      throw NombreNegatifException("Le nombre ne peut pas être négatif");
    }

    int carre = nombre * nombre;
    print("Le carré de $nombre est : $carre");
  } on NombreNegatifException catch (e) {
    print("Erreur : $e");
  } on FormatException {
    print("Erreur : Veuillez entrer un nombre valide !");
  } finally {
    print("Fin de l'opération");
  }
}
