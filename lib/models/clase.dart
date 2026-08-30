import 'package:ejercicio/models/profe.dart';

class Clase {
  final int id;
  final String tipo;
  final String titulo;
  final int duracionMin;
  final int? grupos;

  final Profesor? profesor; // opcional

  Clase({
    required this.id,
    required this.tipo,
    required this.titulo,
    required this.duracionMin,
    this.grupos,
    this.profesor,
  });

  factory Clase.vacca(Map<String, dynamic> json) {
    return Clase(
      id: json['id'],
      tipo: json['tipo'],
      titulo: json['titulo'],
      duracionMin: json['duracion_min'],
      grupos: json['grupos'],
      profesor: json['profesor'] != null
          ? Profesor.fromJson(json['profesor'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tipo': tipo,
      'titulo': titulo,
      'duracion_min': duracionMin,
      'grupos': grupos,
      'profesor': profesor == null
          ? null
          : {
              'id': profesor!.id,
              'nombre': profesor!.nombre,
              'email': profesor!.email,
              'especialidad': profesor!.especialidad,
              'anios_experiencia': profesor!.aniosExperiencia,
              'certificaciones': profesor!.certificaciones,
            },
    };
  }

  Clase copyWith({
    String? tipo,
    String? titulo,
    int? duracionMin,
    int? grupos,
    Profesor? profesor,
  }) {
    return Clase(
      id: id,
      tipo: tipo ?? this.tipo,
      titulo: titulo ?? this.titulo,
      duracionMin: duracionMin ?? this.duracionMin,
      grupos: grupos ?? this.grupos,
      profesor: profesor ?? this.profesor,
    );
  }
}

// ---------- DATOS DE PRUEBA ----------

List<Map<String, dynamic>> clases = [
  {
    "id": 1,
    "tipo": "clase_teorica",
    "titulo": "Fundamentos de IA aplicada al negocio",
    "duracion_min": 90,
    "profesor": {
      "id": "P-001",
      "nombre": "Ana María Restrepo",
      "email": "ana.restrepo@academia.com",
      "especialidad": "Inteligencia Artificial aplicada",
      "anios_experiencia": 8,
      "certificaciones": ["Google AI Essentials", "Prompt Engineering"],
    },
  },
  {
    "id": 2,
    "tipo": "clase_teorica",
    "titulo": "Estrategia de contenido con IA",
    "duracion_min": 120,
    "profesor": {
      "id": "P-001",
      "nombre": "Ana María Restrepo",
      "email": "ana.restrepo@academia.com",
      "especialidad": "Inteligencia Artificial aplicada",
      "anios_experiencia": 8,
      "certificaciones": ["Google AI Essentials", "Prompt Engineering"],
    },
  },
  {
    "id": 3,
    "tipo": "clase_practica",
    "titulo": "Redes sociales con IA",
    "duracion_min": 120,
    "profesor": {
      "id": "P-002",
      "nombre": "Carlos Mendoza Ruiz",
      "email": "carlos.mendoza@academia.com",
      "especialidad": "Social Media Marketing",
      "anios_experiencia": 6,
      "certificaciones": ["Meta Blueprint", "Hootsuite Social Marketing"],
    },
  },
  {
    "id": 4,
    "tipo": "clase_practica",
    "titulo": "Email marketing con IA",
    "duracion_min": 120,
    "profesor": {
      "id": "P-003",
      "nombre": "Laura Gómez Peña",
      "email": "laura.gomez@academia.com",
      "especialidad": "Automatización y CRM",
      "anios_experiencia": 7,
      "certificaciones": ["HubSpot Email Marketing", "Mailchimp Expert"],
    },
  },
  {
    "id": 5,
    "tipo": "clase_practica",
    "titulo": "WhatsApp Business con IA",
    "duracion_min": 120,
    "profesor": {
      "id": "P-002",
      "nombre": "Carlos Mendoza Ruiz",
      "email": "carlos.mendoza@academia.com",
      "especialidad": "Social Media Marketing",
      "anios_experiencia": 6,
      "certificaciones": ["Meta Blueprint", "Hootsuite Social Marketing"],
    },
  },
  {
    "id": 6,
    "tipo": "clase_taller",
    "titulo": "Integración multicanal",
    "duracion_min": 150,
    "grupos": 4,
    "profesor": {
      "id": "P-003",
      "nombre": "Laura Gómez Peña",
      "email": "laura.gomez@academia.com",
      "especialidad": "Automatización y CRM",
      "anios_experiencia": 7,
      "certificaciones": ["HubSpot Email Marketing", "Mailchimp Expert"],
    },
  },
  {
    "id": 7,
    "tipo": "clase_taller",
    "titulo": "Medición y escalamiento",
    "duracion_min": 150,
    "grupos": 4,
    "profesor": {
      "id": "P-001",
      "nombre": "Ana María Restrepo",
      "email": "ana.restrepo@academia.com",
      "especialidad": "Inteligencia Artificial aplicada",
      "anios_experiencia": 8,
      "certificaciones": ["Google AI Essentials", "Prompt Engineering"],
    },
  },
];

List<Clase> misClases = clases.map((j) => Clase.vacca(j)).toList();
