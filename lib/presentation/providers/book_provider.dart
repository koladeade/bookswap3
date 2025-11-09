import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/repositories/book_repository.dart';

class BookProvider extends ChangeNotifier {
  final BookRepository _repo = BookRepository();

  Stream<QuerySnapshot> get booksStream => _repo.getBooksStream();

  bool _loading = false;
  bool get loading => _loading;

  Future<void> addBook({
    required String title,
    required String author,
    required String condition,
    required String ownerId,
    File? coverImage,
  }) async {
    _loading = true;
    notifyListeners();
    await _repo.addBook(
      title: title,
      author: author,
      condition: condition,
      ownerId: ownerId,
      coverImage: coverImage,
    );
    _loading = false;
    notifyListeners();
  }

  Future<void> updateBook({
    required String bookId,
    required String title,
    required String author,
    required String condition,
    File? coverImage,
  }) async {
    _loading = true;
    notifyListeners();
    await _repo.updateBook(
      bookId: bookId,
      title: title,
      author: author,
      condition: condition,
      coverImage: coverImage,
    );
    _loading = false;
    notifyListeners();
  }

  Future<void> deleteBook(String bookId) async {
    _loading = true;
    notifyListeners();
    await _repo.deleteBook(bookId);
    _loading = false;
    notifyListeners();
  }
}
