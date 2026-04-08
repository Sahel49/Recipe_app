import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/recipe_card.dart';
import '../widgets/shimmer_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "breakfast";
  List recipes = [];
  bool isLoading = true;

  // 🔥 SEARCH
  bool isSearching = false;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    setState(() => isLoading = true);

    try {
      final data = await ApiService.fetchRecipes(selectedCategory);

      setState(() {
        recipes = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  Future<void> searchRecipes(String query) async {
    if (query.isEmpty) return;

    setState(() => isLoading = true);

    try {
      final data = await ApiService.searchRecipes(query);

      setState(() {
        recipes = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  Widget categoryChip(String name) {
    bool isSelected = selectedCategory == name.toLowerCase();

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = name.toLowerCase();
            isSearching = false;
          });
          loadRecipes();
        },
        child: Chip(
          label: Text(name),
          backgroundColor: isSelected ? Colors.orange : Colors.grey[200],
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 🔥 APPBAR WITH SEARCH
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade900,
        elevation: 0,
        title: isSearching
            ? TextField(
          controller: searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: "Search recipes...",
            border: InputBorder.none,
          ),
          onSubmitted: (value) async {
            setState(() => isLoading = true);

            final data = await ApiService.searchRecipes(value);

            setState(() {
              recipes = data;
              isLoading = false;
            });
          },
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Hello Dear👋",
                style: TextStyle(color: Colors.white, fontSize: 14,fontWeight:FontWeight.bold)),
            Text("Find Your Recipe",
                style: TextStyle(
                    color: Colors.orangeAccent,
                  fontSize: 12,
                    )),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              isSearching ? Icons.close : Icons.search,
              color: Colors.black,
            ),
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                searchController.clear();
              });
            },
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔥 Categories (hide during search)
            if (!isSearching)
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    categoryChip("Breakfast"),
                    categoryChip("Lunch"),
                    categoryChip("Dinner"),
                    categoryChip("Burger"),
                    categoryChip("Pizza"),
                    categoryChip("Dessert"), // misti
                  ],
                ),
              ),

            const SizedBox(height: 20),

            // 🔥 Recipes
            Expanded(
              child: isLoading
                  ? ListView.builder(
                itemCount: 6,
                itemBuilder: (_, _) => ShimmerCard(),
              )
                  : recipes.isEmpty
                  ? const Center(child: Text("No recipes found"))
                  : ListView.builder(
                itemCount: recipes.length,
                itemBuilder: (context, index) {
                  final item = recipes[index];

                  return RecipeCard(
                    title: item['title'] ?? "",
                    rating: 4.5,
                    image: item['image'] ?? "",
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}