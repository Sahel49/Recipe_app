import 'package:flutter/material.dart';
import '../services/favorite_service.dart'; // ✅ MUST
import '../widgets/recipe_card.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List favorites = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFav();
  }

  void loadFav() async {
    final data = await FavoriteService.getFavorites();

    setState(() {
      favorites = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("❤️ Favorites"),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : favorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final item = favorites[index];

          return RecipeCard(
            title: item['title'] ?? "",
            rating: item['rating'] ?? 0.0,
            image: item['image'] ?? "",
          );
        },
      ),
    );
  }
}