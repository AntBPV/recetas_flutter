class Ingrediente {
  final int? id;
  final int recetaId;
  final String nombre;
  final String cantidad;

  Ingrediente({
    this.id,
    required this.recetaId,
    required this.nombre,
    required this.cantidad,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'receta_id': recetaId,
      'nombre': nombre,
      'cantidad': cantidad,
    };
  }

  factory Ingrediente.fromMap(Map<String, dynamic> map) {
    return Ingrediente(
      id: map['id'],
      recetaId: map['receta_id'],
      nombre: map['nombre'],
      cantidad: map['cantidad'],
    );
  }
}
