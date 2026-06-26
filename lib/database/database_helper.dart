import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/book.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  Future<Database> get database async =>
      _database ??= await _initDB('books.db');

  Future<Database> _initDB(String file) async {
    final path = join(await getDatabasesPath(), file);
    return openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int _) async {
    await db.execute('''
      CREATE TABLE books (
        id        INTEGER PRIMARY KEY AUTOINCREMENT,
        title     TEXT    NOT NULL,
        author    TEXT    NOT NULL,
        genre     TEXT    NOT NULL,
        rating    REAL    NOT NULL,
        cover_url TEXT
      )
    ''');
  }

  // CREATE
  Future<int> create(Book book) async =>
      (await database).insert('books', book.toMap()..remove('id'));

  // READ ALL
  Future<List<Book>> readAll() async {
    final rows = await (await database).query('books', orderBy: 'title ASC');
    return rows.map(Book.fromMap).toList();
  }

  // UPDATE
  Future<int> update(Book book) async =>
      (await database).update('books', book.toMap(),
          where: 'id = ?', whereArgs: [book.id]);

  // DELETE
  Future<int> delete(int id) async =>
      (await database).delete('books', where: 'id = ?', whereArgs: [id]);

  Future<void> close() async => (await database).close();
}