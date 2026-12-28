//** ------------------------------------------------------------------------------------ */
//** Sesi 9 - Instruksi 4:                                                                */
//** Buat `DatabaseHelper` dengan pola Singleton (`lib/helpers/database_helper.dart`)     */
//** yang menginisialisasi tabel `products` dan `transactions` pada method `_createDB`.   */
//** --------------------------------------------------------------------------- */

import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/product_model.dart';
import '../models/transaction_model.dart';

//** Singleton DatabaseHelper yang menginisialisasi tabel products dan transactions     */
//** di _createDB */

class DatabaseHelper {
  //** Membuat satu-satunya instance yang bisa dipanggil dari mana saja                 */
  //** Constructor private agar tidak bisa dibuat instance baru dengan DatabaseHelper() */
  DatabaseHelper._internal();
  static final DatabaseHelper instance = DatabaseHelper._internal();

  static const String _dbName = 'AppKasirYDR.db';
  static const int _dbVersion = 1;

  Database? _database;

  //** Getter untuk mengambil koneksi database */
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB(_dbName);
    return _database!;
  }

  //** Membuka file database di folder penyimpanan perangkat */
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: _createDB,
    );
  }

  //** Membuat tabel saat file database pertama kali dibuat */
  Future<void> _createDB(Database db, int version) async {

    //** Tabel Produk */
    await db.execute('''
      CREATE TABLE products (
        id TEXT PRIMARY KEY,
        sku TEXT NOT NULL,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        price INTEGER NOT NULL,
        image TEXT NOT NULL,
        unit INTEGER NOT NULL DEFAULT 0,
        stock INTEGER NOT NULL DEFAULT 0
      )
    ''');

    //** Tabel Riwayat Transaksi */
    await db.execute('''
      CREATE TABLE transactions (
        id TEXT PRIMARY KEY,
        date_time TEXT NOT NULL,
        items_json TEXT NOT NULL,
        item_count INTEGER NOT NULL DEFAULT 0,
        subtotal INTEGER NOT NULL DEFAULT 0,
        tax INTEGER NOT NULL DEFAULT 0,
        discount INTEGER NOT NULL DEFAULT 0,
        total INTEGER NOT NULL DEFAULT 0,
        cash_received INTEGER NOT NULL DEFAULT 0,
        change_amount INTEGER NOT NULL DEFAULT 0,
        status TEXT NOT NULL
      )
    ''');
  }

  //** Melakukan seed awal 20 produk herbal jika tabel masih kosong, */
  //** serta menyediakan operasi CRUD dan pembaruan stok.            */

  Future<void> seedDefaultProducts(List<ProductModel> defaults) async {
    final db = await database;
    final countResult = await db.rawQuery('SELECT COUNT(*) AS cnt FROM products');
    final count = Sqflite.firstIntValue(countResult) ?? 0;
    if (count > 0) return;

    final batch = db.batch();
    for (final product in defaults) {
      batch.insert(
        'products',
        product.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<List<ProductModel>> getProducts() async {
    final db = await database;
    final rows = await db.query('products', orderBy: 'sku ASC');
    return rows.map((row) => ProductModel.fromMap(row)).toList();
  }

  Future<int> updateProductStock(String productId, int newStock) async {
    final db = await database;
    return db.update(
      'products',
      {'stock': newStock < 0 ? 0 : newStock},
      where: 'id = ?',
      whereArgs: [productId],
    );
  }

  Future<void> insertTransaction(TransactionModel model) async {
    final db = await database;
    await db.insert(
      'transactions',
      model.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<TransactionModel>> getTransactions() async {
    final db = await database;
    final rows = await db.query(
      'transactions',
      orderBy: 'date_time DESC',
    );
    return rows.map((row) => TransactionModel.fromMap(row)).toList();
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }

  //** Untuk mencetak isi kedua tabel ke konsol (debugPrint) */
  //** Pencetakan dilakukan melalui Tombol 'Debug Print' di profile.dart */
  Future<void> debugPrintTables() async {
  final db = await database;
  final products = await db.query('products');
  final transactions = await db.query('transactions', orderBy: 'date_time DESC');

  debugPrint('=== PRODUCTS (${products.length}) ===');
  for (final row in products) {
    debugPrint(row.toString());
  }

  debugPrint('=== TRANSACTIONS (${transactions.length}) ===');
  for (final row in transactions) {
    debugPrint(row.toString());
  }
}
}