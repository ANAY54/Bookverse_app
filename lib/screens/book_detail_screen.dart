import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BookDetailScreen extends StatelessWidget {
  final dynamic book;

  const BookDetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final info = book['volumeInfo'];

    return Scaffold(
      appBar: AppBar(title: Text(info['title'] ?? "")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (info['imageLinks'] != null)
              CachedNetworkImage(
                imageUrl: info['imageLinks']['thumbnail'],
                height: 200,
              ),
            const SizedBox(height: 20),
            Text(info['title'] ?? "",
                style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 10),
            Text(info['description'] ?? "No description"),
          ],
        ),
      ),
    );
  }
}