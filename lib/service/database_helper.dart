import 'package:expense_tracker/model/transationalmodel.dart';
import 'package:expense_tracker/model/userdet_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initdb();
    return _database!;
  }

  Future<Database> initdb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, "user.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE user (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nickname TEXT NOT NULL,
            total_balance REAL NOT NULL,
            monthly_income REAL NOT NULL
          )
        ''');

        // await db.execute('''
        //   CREATE TABLE categories (
        //     id INTEGER PRIMARY KEY AUTOINCREMENT,
        //     name TEXT NOT NULL,
        //     type TEXT NOT NULL
        //   )
        // ''');

        await db.execute('''
          CREATE TABLE transactions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            amount REAL NOT NULL,
            type TEXT NOT NULL,
            date TEXT NOT NULL,
            note TEXT
          )
        ''');
      },
    );
  }

  // USER
  Future<int> insertUser(UserdetModel user) async {
    final db = await database;
    return await db.insert("user", user.tomap());
  }

  Future<int> updateUser(UserdetModel user) async {
    final db = await database;
    return await db.update(
      "user",
      user.tomap(),
      where: "id = ?",
      whereArgs: [user.id],
    );
  }

  Future<int> deleteUser(int id) async {
    final db = await database;
    return await db.delete("user", where: "id = ?", whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await database;
    return await db.query('user');
  }

  // CATEGORY
  // Future<int> insertCategory(Categorymodel category) async {
  //   final db = await database;
  //   return await db.insert("categories", category.toMap());
  // }

  // Future<int> updateCategory(Categorymodel category) async {
  //   final db = await database;
  //   return await db.update(
  //     "categories",
  //     category.toMap(),
  //     where: "id = ?",
  //     whereArgs: [category.id],
  //   );
  // }

  // Future<int> deleteCategory(int id) async {
  //   final db = await database;
  //   return await db.delete("categories", where: "id = ?", whereArgs: [id]);
  // }

  // Future<List<Map<String, dynamic>>> getCategories() async {
  //   final db = await database;
  //   return await db.query('categories');
  // }

  // TRANSACTION
  Future<int> insertTransaction(Transational transaction) async {
    final db = await database;
    return await db.insert("transactions", transaction.toMap());
  }

  Future<int> updateTransaction(Transational transaction) async {
    final db = await database;
    return await db.update(
      "transactions",
      transaction.toMap(),
      where: "id = ?",
      whereArgs: [transaction.id],
    );
  }

  Future<int> deleteTransaction(int id) async {
    final db = await database;
    return await db.delete("transactions", where: "id = ?", whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getTransations() async {
    final db = await database;
    return await db.query('transactions');
  }
}
