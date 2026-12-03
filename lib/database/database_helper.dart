import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/producto.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, 'inventario.db');

      return await openDatabase(
        path,
        version: 1,
        onCreate: _onCreate,
      );
    } catch (e) {
      throw Exception('Error al inicializar la base de datos: $e');
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE productos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        precio REAL NOT NULL CHECK (precio >= 0),
        cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
      )
    ''');
  }

  Future<int> insertarProducto(Producto producto) async {
    try {
      final db = await database;
      final map = producto.toMap()..remove('id');
      return await db.insert(
        'productos',
        map,
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
    } catch (e) {
      throw Exception('Error al registrar el producto: $e');
    }
  }

  Future<List<Producto>> obtenerProductos() async {
    try {
      final db = await database;
      final maps = await db.query(
        'productos',
        orderBy: 'nombre COLLATE NOCASE ASC',
      );
      return maps.map((map) => Producto.fromMap(map)).toList();
    } catch (e) {
      throw Exception('Error al consultar los productos: $e');
    }
  }

  Future<int> actualizarProducto(Producto producto) async {
    try {
      if (producto.id == null) {
        throw Exception('El ID del producto es obligatorio para actualizar.');
      }
      final db = await database;
      return await db.update(
        'productos',
        producto.toMap(),
        where: 'id = ?',
        whereArgs: [producto.id],
      );
    } catch (e) {
      throw Exception('Error al actualizar el producto: $e');
    }
  }

  Future<int> eliminarProducto(int id) async {
    try {
      final db = await database;
      return await db.delete(
        'productos',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception('Error al eliminar el producto: $e');
    }
  }
}