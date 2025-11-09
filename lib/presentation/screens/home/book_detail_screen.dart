import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../providers/book_provider.dart';
import '../../providers/auth_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BookDetailScreen extends StatefulWidget {
  final String? bookId;
  final bool isEdit;

  const BookDetailScreen({super.key, this.bookId, required this.isEdit});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  String _condition = 'New';
  File? _imageFile;

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.bookId != null) {
      _loadBookData();
    }
  }

  void _loadBookData() async {
    final doc = await FirebaseFirestore.instance
        .collection('books')
        .doc(widget.bookId)
        .get();
    final data = doc.data();
    if (data != null) {
      _titleController.text = data['title'];
      _authorController.text = data['author'];
      _condition = data['condition'];
    }
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(widget.isEdit ? 'Edit Book' : 'Add Book')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: _authorController,
              decoration: const InputDecoration(labelText: 'Author'),
            ),
            DropdownButton<String>(
              value: _condition,
              items: const [
                DropdownMenuItem(value: 'New', child: Text('New')),
                DropdownMenuItem(value: 'Like New', child: Text('Like New')),
                DropdownMenuItem(value: 'Good', child: Text('Good')),
                DropdownMenuItem(value: 'Used', child: Text('Used')),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _condition = val);
              },
            ),
            const SizedBox(height: 16),
            _imageFile != null
                ? Image.file(_imageFile!, height: 150)
                : const SizedBox.shrink(),
            ElevatedButton(
              onPressed: _pickImage,
              child: const Text('Pick Cover Image'),
            ),
            const SizedBox(height: 16),
            bookProvider.loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      if (widget.isEdit && widget.bookId != null) {
                        await bookProvider.updateBook(
                          bookId: widget.bookId!,
                          title: _titleController.text,
                          author: _authorController.text,
                          condition: _condition,
                          coverImage: _imageFile,
                        );
                      } else {
                        await bookProvider.addBook(
                          title: _titleController.text,
                          author: _authorController.text,
                          condition: _condition,
                          ownerId: authProvider.user!.uid,
                          coverImage: _imageFile,
                        );
                      }
                      Navigator.pop(context);
                    },
                    child: Text(widget.isEdit ? 'Update' : 'Add'),
                  ),
          ],
        ),
      ),
    );
  }
}
