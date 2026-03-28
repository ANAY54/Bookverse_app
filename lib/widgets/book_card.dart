import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BookCard extends StatelessWidget {
  final dynamic book;
  final VoidCallback onTap;
  final VoidCallback onSave;

  const BookCard({
    super.key,
    required this.book,
    required this.onTap,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final info = book['volumeInfo'];

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(
              child: info['imageLinks'] != null
                  ? CachedNetworkImage(
                imageUrl: info['imageLinks']['thumbnail'],
                fit: BoxFit.cover,
              )
                  : const Icon(Icons.book, size: 50),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Text(
                    info['title'] ?? "No Title",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  IconButton(
                    icon: const Icon(Icons.favorite_border),
                    onPressed: onSave,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}