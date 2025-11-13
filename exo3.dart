import 'dart:io';

void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw Exception("Mot de passe trop court");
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
