class Citoyen {
  final String id;
  final String nom;
  final String prenom;
  final int age;
  final String sexe;
  final String profession;

  Citoyen({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.age,
    required this.sexe,
    required this.profession,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'nom': nom,
    'prenom': prenom,
    'age': age,
    'sexe': sexe,
    'profession': profession,
  };
}