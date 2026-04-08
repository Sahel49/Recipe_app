

import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiKey = "30f7f5fb07ba4a8faead69fe8ddd8482";

  // 🔥 Category / Query (Burger, Pizza, etc)
  static Future<List<dynamic>> fetchRecipes(String category) async {
    final url =
        "https://api.spoonacular.com/recipes/complexSearch?query=$category&number=10&apiKey=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['results'];
    } else {
      throw Exception("Failed to load recipes");
    }
  }

  // 🔥 Search Function (fix error)
  static Future<List<dynamic>> searchRecipes(String query) async {
    final url =
        "https://api.spoonacular.com/recipes/complexSearch?query=$query&number=10&apiKey=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['results'];
    } else {
      throw Exception("Search failed");
    }
  }
}