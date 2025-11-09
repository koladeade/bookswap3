import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../providers/book_provider.dart';
import '../../providers/auth_provider.dart';
import '../home/book_detail_screen.dart';

class BrowseListingsScreen extends StatelessWidget {
  const BrowseListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Browse Listings')),
      body: StreamBuilder<QuerySnapshot>(
        stream: bookProvider.booksStream,
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());

          final books = snapshot.data!.docs;

          if (books.isEmpty)
            return const Center(child: Text('No books found.'));

          return ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              final data = book.data() as Map<String, dynamic>;
              final isOwner = data['ownerId'] == authProvider.user?.uid;

              return ListTile(
                leading: data['coverImage'] != null
                    ? Image.network(
                        data['coverImage'],
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      )
                    : const Icon(Icons.book),
                title: Text(data['title']),
                subtitle: Text('${data['author']} - ${data['condition']}'),
                trailing: isOwner
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BookDetailScreen(
                                    bookId: book.id,
                                    isEdit: true,
                                  ),
                                ),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              bookProvider.deleteBook(book.id);
                            },
                          ),
                        ],
                      )
                    : null,
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const BookDetailScreen(isEdit: false),
            ),
          );
        },
      ),
    );
  }
}
