import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:swe404app/models/expense.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async => _database ??= await _initDB('expenses.db');

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    return await openDatabase(join(dbPath, filePath), version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async => db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        amount REAL NOT NULL
      )
    ''');

  Future<int> insertExpense(Expense expense) async =>
      (await database).insert('expenses', expense.toMap());

  Future<List<Expense>> fetchAllExpenses() async {
    final db = await database;
    final result = await db.query('expenses', orderBy: 'id DESC');
    return result.map(Expense.fromMap).toList();
  }
}
