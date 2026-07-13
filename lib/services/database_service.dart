import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/cart_item_model.dart';
import '../models/wishlist_item_model.dart';

class DatabaseService {
  static Database? _database;
  static const String _dbName = 'laptop_store.db';
  static const String _tableName = 'cart_items';
  static const String _wishlistTable = 'wishlist_items';
  static const int _dbVersion = 2;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        productId INTEGER NOT NULL,
        title TEXT NOT NULL,
        price REAL NOT NULL,
        quantity INTEGER NOT NULL DEFAULT 1,
        thumbnail TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $_wishlistTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        productId INTEGER NOT NULL UNIQUE,
        title TEXT NOT NULL,
        price REAL NOT NULL,
        thumbnail TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  static Future<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE $_wishlistTable (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          productId INTEGER NOT NULL UNIQUE,
          title TEXT NOT NULL,
          price REAL NOT NULL,
          thumbnail TEXT NOT NULL,
          createdAt TEXT NOT NULL
        )
      ''');
    }
  }

  static Future<int> insertCartItem(CartItem item) async {
    final db = await database;

    final existing = await db.query(
      _tableName,
      where: 'productId = ?',
      whereArgs: [item.productId],
    );

    if (existing.isNotEmpty) {
      final existingItem = CartItem.fromMap(existing.first);
      return await db.update(
        _tableName,
        {'quantity': existingItem.quantity + item.quantity},
        where: 'productId = ?',
        whereArgs: [item.productId],
      );
    }

    return await db.insert(_tableName, item.toMap());
  }

  static Future<List<CartItem>> getCartItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      orderBy: 'createdAt DESC',
    );

    return List.generate(maps.length, (i) {
      return CartItem.fromMap(maps[i]);
    });
  }

  static Future<CartItem?> getCartItemById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return CartItem.fromMap(maps.first);
    }
    return null;
  }

  static Future<int> updateCartItem(int id, int quantity) async {
    final db = await database;
    return await db.update(
      _tableName,
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> deleteCartItem(int id) async {
    final db = await database;
    return await db.delete(_tableName, where: 'id = ?', whereArgs: [id]);
  }

  static Future<int> clearCart() async {
    final db = await database;
    return await db.delete(_tableName);
  }

  static Future<int> getCartItemCount() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(quantity) as total FROM $_tableName',
    );
    final total = result.first['total'];
    return total != null ? total as int : 0;
  }

  static Future<int> insertWishlistItem(WishlistItem item) async {
    final db = await database;
    return await db.insert(
      _wishlistTable,
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<WishlistItem>> getWishlistItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _wishlistTable,
      orderBy: 'createdAt DESC',
    );

    return List.generate(maps.length, (i) {
      return WishlistItem.fromMap(maps[i]);
    });
  }

  static Future<int> deleteWishlistItem(int productId) async {
    final db = await database;
    return await db.delete(
      _wishlistTable,
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }

  static Future<bool> isWishlisted(int productId) async {
    final db = await database;
    final result = await db.query(
      _wishlistTable,
      where: 'productId = ?',
      whereArgs: [productId],
      limit: 1,
    );
    return result.isNotEmpty;
  }
}
