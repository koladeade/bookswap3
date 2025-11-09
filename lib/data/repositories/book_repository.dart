import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class BookRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  CollectionReference get booksRef => _firestore.collection('books');

  // Add a book
  Future<void> addBook({
    required String title,
    required String author,
    required String condition,
    required String ownerId,
    File? coverImage,
  }) async {
    String? imageUrl;
    if (coverImage != null) {
      final ref = _storage.ref().child(
        'book_covers/${DateTime.now().millisecondsSinceEpoch}',
      );
      await ref.putFile(coverImage);
      imageUrl = await ref.getDownloadURL();
    }

    await booksRef.add({
      'title': title,
      'author': author,
      'condition': condition,
      'ownerId': ownerId,
      'coverImage': imageUrl,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Update a book (owner only)
  Future<void> updateBook({
    required String bookId,
    required String title,
    required String author,
    required String condition,
    File? coverImage,
  }) async {
    Map<String, dynamic> data = {
      'title': title,
      'author': author,
      'condition': condition,
    };

    if (coverImage != null) {
      final ref = _storage.ref().child(
        'book_covers/${DateTime.now().millisecondsSinceEpoch}',
      );
      await ref.putFile(coverImage);
      data['coverImage'] = await ref.getDownloadURL();
    }

    await booksRef.doc(bookId).update(data);
  }

  // Delete a book
  Future<void> deleteBook(String bookId) async {
    await booksRef.doc(bookId).delete();
  }

  // Stream for real-time updates
  Stream<QuerySnapshot> getBooksStream() {
    return booksRef.orderBy('createdAt', descending: true).snapshots();
  }
}
