
class Persona {

  int? id;
  String nombre;
  String apellido;
  String cedula;
  int edad;
  String ciudad;

  Persona({
    this.id,
    required this.nombre,
    required this.apellido,
    required this.cedula,
    required this.edad,
    required this.ciudad,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'apellido': apellido,
      'cedula': cedula,
      'edad': edad,
      'ciudad': ciudad,
    };
  }
}
