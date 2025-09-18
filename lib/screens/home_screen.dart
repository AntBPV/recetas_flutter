import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../data/hive_manager.dart';
import '../models/receta.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Receta> recetas = [];
  List<int> favoritos = [];

  @override
  void initState() {
    super.initState();
    cargarRecetas();
    cargarFavoritos();
  }

  void cargarRecetas() async {
    final data = await DatabaseHelper.instance.getRecetas();
    setState(() => recetas = data);
  }

  void cargarFavoritos() {
    setState(() => favoritos = HiveManager.getFavoritos());
  }

  void toggleFavorito(int recetaId) {
    setState(() {
      if (favoritos.contains(recetaId)) {
        favoritos.remove(recetaId);
        HiveManager.removeFavorito(recetaId);
      } else {
        favoritos.add(recetaId);
        HiveManager.addFavorito(recetaId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recetas"),
        actions: [
          IconButton(
            icon: Icon(Icons.star),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FavoritosScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: recetas.length,
        itemBuilder: (context, index) {
          final receta = recetas[index];
          final esFavorito = favoritos.contains(receta.id);

          return ListTile(
            title: Text(receta.titulo),
            subtitle: Text("${receta.categoria} - ${receta.tiempo} min"),
            trailing: IconButton(
              icon: Icon(
                esFavorito ? Icons.star : Icons.star_border,
                color: esFavorito ? Colors.yellow : null,
              ),
              onPressed: () => toggleFavorito(receta.id!),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(receta: receta)),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await DatabaseHelper.instance.insertReceta(
            Receta(
              titulo: "Torta de Chocolate",
              categoria: "Postre",
              tiempo: 45,
            ),
          );
          cargarRecetas();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class FavoritosScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final favoritos = HiveManager.getFavoritos();
    return Scaffold(
      appBar: AppBar(title: Text("Favoritos")),
      body: favoritos.isEmpty
          ? Center(child: Text("No tienes recetas favoritas"))
          : ListView.builder(
              itemCount: favoritos.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text("Receta ID: ${favoritos[index]}"));
              },
            ),
    );
  }
}
