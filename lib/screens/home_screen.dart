import 'package:flutter/material.dart';
import '../services/book_api_service.dart';
import '../widgets/book_card.dart';
import '../utils/storage_service.dart';
import 'book_detail_screen.dart';
import 'library_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = TextEditingController();
  final api = BookApiService();

  List books = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadTrending();
  }

  void loadTrending() async {
    setState(() => isLoading = true);
    final result = await api.searchBooks("bestsellers");
    setState(() {
      books = result;
      isLoading = false;
    });
  }

  void searchBooks() async {
    setState(() => isLoading = true);
    final result = await api.searchBooks(controller.text);
    setState(() {
      books = result;
      isLoading = false;
    });
  }

  void saveBook(dynamic book) async {
    await StorageService.saveBook(book);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Saved ❤️")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BookVerse 📚"),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LibraryScreen()),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Search books...",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: searchBooks,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),

            isLoading
                ? const CircularProgressIndicator()
                : Expanded(
              child: GridView.builder(
                itemCount: books.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                ),
                itemBuilder: (context, index) {
                  final book = books[index];

                  return BookCard(
                    book: book,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              BookDetailScreen(book: book),
                        ),
                      );
                    },
                    onSave: () => saveBook(book),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}