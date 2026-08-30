class Profesor {
  final String id;
  final String nombre;
  final String email;
  final String especialidad;
  final int aniosExperiencia;
  final List<String> certificaciones;

  Profesor(
    this.id,
    this.nombre,
    this.email,
    this.especialidad,
    this.aniosExperiencia,
    this.certificaciones,
  );

  factory Profesor.fromJson(Map<String, dynamic> json) {
    return Profesor(
      json['id'],
      json['nombre'],
      json['email'],
      json['especialidad'],
      json['anios_experiencia'],
      List<String>.from(json['certificaciones']),
    );
  }
}
