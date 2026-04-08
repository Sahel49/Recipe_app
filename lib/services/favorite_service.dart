class FavoriteService {
  static List<Map<String, dynamic>> favorites = [];

  static Future<void> toggleFavorite(Map<String, dynamic> item) async {
    bool exists = favorites.any((e) => e['title'] == item['title']);

    if (exists) {
      favorites.removeWhere((e) => e['title'] == item['title']);
    } else {
      favorites.add(item);
    }
  }

  static Future<bool> isFavorite(String title) async {
    return favorites.any((e) => e['title'] == title);
  }

  static Future<List<Map<String, dynamic>>> getFavorites() async {
    return favorites;
  }
}