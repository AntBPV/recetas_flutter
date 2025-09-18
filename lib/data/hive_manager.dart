import 'package:hive_flutter/hive_flutter.dart';

class HiveManager {
  static Future init() async {
    await Hive.initFlutter();
    await Hive.openBox('favoritos');
    await Hive.openBox('settings');
  }

  static void addFavorito(int recetaId) {
    final box = Hive.box('favoritos');
    final favoritos = List<int>.from(box.get('lista', defaultValue: <int>[]));
    if (!favoritos.contains(recetaId)) {
      favoritos.add(recetaId);
      box.put('lista', favoritos);
    }
  }

  static void removeFavorito(int recetaId) {
    final box = Hive.box('favoritos');
    final favoritos = List<int>.from(box.get('lista', defaultValue: <int>[]));
    favoritos.remove(recetaId);
    box.put('lista', favoritos);
  }

  static List<int> getFavoritos() {
    final box = Hive.box('favoritos');
    return List<int>.from(box.get('lista', defaultValue: <int>[]));
  }

  static void setTema(String tema) {
    final box = Hive.box('settings');
    box.put('tema', tema);
  }

  static String getTema() {
    final box = Hive.box('settings');
    return box.get('tema', defaultValue: 'claro');
  }
}
