import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/book.dart';

class BookProvider extends ChangeNotifier {
  List<Book> _books = [];
  bool _loading = false;

  List<Book> get books   => _books;
  bool       get loading => _loading;

  // Primer libro como "destacado"
  Book? get featured => _books.isNotEmpty ? _books.first : null;

  Future<void> loadBooks() async {
    _loading = true;
    notifyListeners();
    _books = await DatabaseHelper.instance.readAll();
    _loading = false;
    notifyListeners();
  }

  Future<void> addBook(Book book) async {
    await DatabaseHelper.instance.create(book);
    await loadBooks();
  }

  Future<void> updateBook(Book book) async {
    await DatabaseHelper.instance.update(book);
    await loadBooks();
  }

  Future<void> deleteBook(int id) async {
    await DatabaseHelper.instance.delete(id);
    await loadBooks();
  }
}