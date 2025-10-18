import 'package:otomediaproject/data/user_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'userdb.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            phone TEXT
          )
        ''');
      },
    );
  }

  Future<List<UserModel>> getUsers() async {
    final dbClient = await db;
    final res = await dbClient.query('users');
    return res.map((e) => UserModel.fromMap(e)).toList();
  }

  Future<int> insertUser(UserModel user) async {
    final dbClient = await db;
    return await dbClient.insert('users', user.toMap());
  }

  Future<int> updateUser(UserModel user) async {
    final dbClient = await db;
    return await dbClient.update('users', user.toMap(), where: 'id = ?', whereArgs: [user.id]);
  }

  Future<int> deleteUser(int id) async {
    final dbClient = await db;
    return await dbClient.delete('users', where: 'id = ?', whereArgs: [id]);
  }
}
