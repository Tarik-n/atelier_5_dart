import 'dart:io';

class MotdepasseCourtException implements Exception {
  String message;
  MotdepasseCourtException(this.message);

  @override
  String toString() => "MotdepasseCourtException: $message";
}

void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw MotdepasseCourtException(
      "Le mot de passe doit contenir au moins 6 caractères",
    );
  }
}

void main() {
  print("Veuillez saisir votre mot de passe : ");
  String? mp = stdin.readLineSync();

  try {
    verifierMotdepasse(mp!);
    print("Mot de passe valide");
  } catch (e) {
    print("Erreur : $e");
  }
}
