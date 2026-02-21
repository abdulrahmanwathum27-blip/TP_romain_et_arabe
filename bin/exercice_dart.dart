import 'dart:io';

void main() {
  print('=== Convertisseur Nombres Arabes <-> Romains ===\n');

  while (true) {
    print('\nChoisissez une option :');
    print('1. Arabe -> Romain');
    print('2. Romain -> Arabe');
    print('3. Quitter');
    stdout.write('Votre choix (1/2/3) : ');

    String? choix = stdin.readLineSync();

    switch (choix) {
      case '1':
        convertirArabeVersRomain();
        break;
      case '2':
        convertirRomainVersArabe();
        break;
      case '3':
        print('Au revoir !');
        return;
      default:
        print('Option invalide, veuillez réessayer.');
    }
  }
}

// Convertit un nombre arabe (entier) en chiffre romain
void convertirArabeVersRomain() {
  stdout.write('Entrez un nombre entier (1 à 1000000) : ');
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print('Entrée invalide.');
    return;
  }

  int? nombre = int.tryParse(input);
  if (nombre == null) {
    print('Veuillez entrer un nombre valide.');
    return;
  }

  if (nombre < 1 || nombre > 1000000) {
    print('Le nombre doit être compris entre 1 et 1000000.');
    return;
  }

  String romain = arabeToRomain(nombre);
  print('Résultat : $nombre = $romain');
}

// Convertit un chiffre romain en nombre arabe
void convertirRomainVersArabe() {
  stdout.write('Entrez un chiffre romain (ex: XIV) : ');
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print('Entrée invalide.');
    return;
  }

  String romain = input.trim().toUpperCase();
  try {
    int nombre = romainToArabe(romain);
    print('Résultat : $romain = $nombre');
  } catch (e) {
    print('Erreur : ${e.toString()}');
  }
}

// Conversion arabe -> romain
String arabeToRomain(int nombre) {
  // Listes des valeurs et symboles romains (ordre décroissant)
  List<int> valeurs = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
  List<String> symboles = [
    'M',
    'CM',
    'D',
    'CD',
    'C',
    'XC',
    'L',
    'XL',
    'X',
    'IX',
    'V',
    'IV',
    'I',
  ];

  String resultat = '';
  int reste = nombre;

  for (int i = 0; i < valeurs.length; i++) {
    while (reste >= valeurs[i]) {
      resultat += symboles[i];
      reste -= valeurs[i];
    }
  }

  return resultat;
}

// Conversion romain -> arabe
int romainToArabe(String romain) {
  // Mapper les caractères individuels
  Map<String, int> map = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };

  // Vérification que tous les caractères sont valides
  for (int i = 0; i < romain.length; i++) {
    if (!map.containsKey(romain[i])) {
      throw FormatException('Caractère invalide : ${romain[i]}');
    }
  }

  int total = 0;
  int prevValue = 0;

  // Parcours de droite à gauche
  for (int i = romain.length - 1; i >= 0; i--) {
    int currentValue = map[romain[i]]!;

    if (currentValue < prevValue) {
      total -= currentValue;
    } else {
      total += currentValue;
    }

    prevValue = currentValue;
  }

  // Validation supplémentaire : on vérifie que la conversion inverse donne le même romain
  // Cela permet de détecter des combinaisons invalides comme "IIX"
  if (romain != arabeToRomain(total)) {
    throw FormatException(
      'Le chiffre romain n\'est pas valide (ordre incorrect).',
    );
  }

  return total;
}
