import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../data/hive_manager.dart';
import '../models/receta.dart';
import '../models/ingrediente.dart';

class DetailScreen extends StatefulWidget {
  final Receta receta;

  DetailScreen({required this.receta});

  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  List<Ingrediente> ingredientes = [];
  bool esFavorito = false;

  @override
  void initState() {
    super.initState();
    cargarIngredientes();
    cargarFavorito();
  }

  void cargarIngredientes() async {
    final db = await DatabaseHelper.instance.database;
    final result = await db.query(
      'ingredientes',
      where: 'receta_id = ?',
      whereArgs: [widget.receta.id],
    );
    setState(() {
      ingredientes = result.map((e) => Ingrediente.fromMap(e)).toList();
    });
  }

  void cargarFavorito() {
    final favs = HiveManager.getFavoritos();
    setState(() {
      esFavorito = favs.contains(widget.receta.id);
    });
  }

  void toggleFavorito() {
    setState(() {
      if (esFavorito) {
        HiveManager.removeFavorito(widget.receta.id!);
        esFavorito = false;
      } else {
        HiveManager.addFavorito(widget.receta.id!);
        esFavorito = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final receta = widget.receta;

    return Scaffold(
      appBar: AppBar(
        title: Text(receta.titulo),
        actions: [
          IconButton(
            icon: Icon(
              esFavorito ? Icons.star : Icons.star_border,
              color: esFavorito ? Colors.yellow : null,
            ),
            onPressed: toggleFavorito,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Categoría: ${receta.categoria}",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              "Tiempo: ${receta.tiempo} min",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              "Ingredientes:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: ingredientes.length,
                itemBuilder: (context, index) {
                  final ing = ingredientes[index];
                  return ListTile(
                    title: Text(ing.nombre),
                    subtitle: Text(ing.cantidad),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
