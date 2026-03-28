import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String key = "saved_books";

  static Future<void> saveBook(Map<String, dynamic> book) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> books = prefs.getStringList(key) ?? [];

    books.add(jsonEncode(book));
    await prefs.setStringList(key, books);
  }

  static Future<List<Map<String, dynamic>>> getBooks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> books = prefs.getStringList(key) ?? [];

    return books
        .map((b) => jsonDecode(b) as Map<String, dynamic>)
        .toList();
  }
}