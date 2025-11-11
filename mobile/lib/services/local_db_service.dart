import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalDbService {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'recensement.db');

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE citoyens (
            id TEXT PRIMARY KEY,
            nom TEXT,
            prenom TEXT,
            age INTEGER,
            sexe TEXT,
            profession TEXT,
            zone TEXT,
            synced INTEGER
          )
        ''');
        await db.execute('''
          CREATE TABLE zones (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT
          )
        ''');
      },
    );
    return _db!;
  }

  Future<void> insertCitoyen(Map<String, dynamic> citoyen) async {
    final db = await database;
    await db.insert(
      'citoyens',
      citoyen,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> query(
      String table, {
        required String where,
        List<Object?>? whereArgs,
      }) async {
    final db = await database;
    return db.query(table, where: where, whereArgs: whereArgs);
  }

  Future<int> update(
      String table,
      Map<String, dynamic> values, {
        required String where,
        List<Object?>? whereArgs,
      }) async {
    final db = await database;
    return db.update(table, values, where: where, whereArgs: whereArgs);
  }
}