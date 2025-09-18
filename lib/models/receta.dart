class Receta {
  final int? id;
  final String titulo;
  final String categoria;
  final int tiempo;

  Receta({
    this.id,
    required this.titulo,
    required this.categoria,
    required this.tiempo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'categoria': categoria,
      'tiempo': tiempo,
    };
  }

  factory Receta.fromMap(Map<String, dynamic> map) {
    return Receta(
      id: map['id'],
      titulo: map['titulo'],
      categoria: map['categoria'],
      tiempo: map['tiempo'],
    );
  }
}
