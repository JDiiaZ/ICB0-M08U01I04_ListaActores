import 'dart:convert';

class Actor {
  int id;
  String name; //Nombre del Actor
  String profilePath; //Path de la imagen del Actor
  String biography; // La usaremos en la pantalla de detalle
  double popularity; //Pantalla detalle

  Actor({
    required this.id,
    required this.name,
    required this.profilePath,
    required this.biography,
    required this.popularity,
  });

  //Cambiamos el mapeo correctamente para actores
  factory Actor.fromMap(Map<String, dynamic> map) {
    return Actor(
      id: map['id'] as int,
      name: map['name'] ?? '',
      profilePath: map['profile_path'] ?? '',
      biography: map['biography'] ?? '',
      popularity: map['popularity']?.toDouble() ?? 0.0,
    );
  }

  factory Actor.fromJson(String source) => Actor.fromMap(json.decode(source));
}
