
class Profesor {
  final String id;
  final String nombre;
  final String email;
  final String especialidad;
  final int aniosExperiencia;
  final List<String> certificaciones;

  Profesor({
    required this.id,
    required this.nombre,
    required this.email,
    required this.especialidad,
    required this.aniosExperiencia,
    required this.certificaciones,
  });

  factory Profesor.fromJson(Map<String, dynamic> json) {
    return Profesor(
      id: json['id'],
      nombre: json['nombre'],
      email: json['email'],
      especialidad: json['especialidad'],
      aniosExperiencia: json['anios_experiencia'],
      certificaciones:
          List<String>.from(json['certificaciones']),
    );
  }
}
