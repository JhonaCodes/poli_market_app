class Persona {
  final String id;
  final String nombre;
  final String documento;
  final String perfil;
  final String? email;
  final String? telefono;

  Persona({
    required this.id,
    required this.nombre,
    required this.documento,
    required this.perfil,
    this.email,
    this.telefono,
  });

  factory Persona.fromJson(Map<String, dynamic> json) {
    return Persona(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      documento: json['documento'] as String,
      perfil: json['perfil'] as String,
      email: json['email'] as String?,
      telefono: json['telefono'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'documento': documento,
      'perfil': perfil,
      'email': email,
      'telefono': telefono,
    };
  }
}

class CrearPersonaRequest {
  final String nombre;
  final String documento;
  final String perfil;
  final String? email;
  final String? telefono;

  CrearPersonaRequest({
    required this.nombre,
    required this.documento,
    required this.perfil,
    this.email,
    this.telefono,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'nombre': nombre,
      'documento': documento,
      'perfil': perfil,
    };

    // Solo incluir email y telefono si no son null ni vacíos
    if (email != null && email!.isNotEmpty) {
      map['email'] = email!;
    }
    if (telefono != null && telefono!.isNotEmpty) {
      map['telefono'] = telefono!;
    }

    return map;
  }
}
