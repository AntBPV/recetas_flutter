import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/receta.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('recetas.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE recetas (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      titulo TEXT,
      categoria TEXT,
      tiempo INTEGER
    )
  ''');

    await db.execute('''
    CREATE TABLE ingredientes (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      receta_id INTEGER,
      nombre TEXT,
      cantidad TEXT,
      FOREIGN KEY (receta_id) REFERENCES recetas (id)
    )
  ''');

    // Insertar recetas de ejemplo
    int id1 = await db.insert('recetas', {
      'titulo': 'Torta de Chocolate',
      'categoria': 'Postre',
      'tiempo': 45,
    });

    int id2 = await db.insert('recetas', {
      'titulo': 'Ensalada César',
      'categoria': 'Entrada',
      'tiempo': 15,
    });

    int id3 = await db.insert('recetas', {
      'titulo': 'Pasta Alfredo',
      'categoria': 'Plato Fuerte',
      'tiempo': 30,
    });

    // Ingredientes para Torta de Chocolate
    await db.insert('ingredientes', {
      'receta_id': id1,
      'nombre': 'Harina',
      'cantidad': '2 tazas',
    });
    await db.insert('ingredientes', {
      'receta_id': id1,
      'nombre': 'Cacao en polvo',
      'cantidad': '1 taza',
    });
    await db.insert('ingredientes', {
      'receta_id': id1,
      'nombre': 'Azúcar',
      'cantidad': '1 taza',
    });

    // Ingredientes para Ensalada César
    await db.insert('ingredientes', {
      'receta_id': id2,
      'nombre': 'Lechuga',
      'cantidad': '1 unidad',
    });
    await db.insert('ingredientes', {
      'receta_id': id2,
      'nombre': 'Pechuga de pollo',
      'cantidad': '200 g',
    });
    await db.insert('ingredientes', {
      'receta_id': id2,
      'nombre': 'Aderezo César',
      'cantidad': '50 ml',
    });

    // Ingredientes para Pasta Alfredo
    await db.insert('ingredientes', {
      'receta_id': id3,
      'nombre': 'Pasta fettuccine',
      'cantidad': '250 g',
    });
    await db.insert('ingredientes', {
      'receta_id': id3,
      'nombre': 'Crema de leche',
      'cantidad': '200 ml',
    });
    await db.insert('ingredientes', {
      'receta_id': id3,
      'nombre': 'Queso parmesano',
      'cantidad': '50 g',
    });
  }

  // Métodos CRUD básicos para recetas
  Future<int> insertReceta(Receta receta) async {
    final db = await instance.database;
    return await db.insert('recetas', receta.toMap());
  }

  Future<List<Receta>> getRecetas() async {
    final db = await instance.database;
    final result = await db.query('recetas');
    return result.map((e) => Receta.fromMap(e)).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
