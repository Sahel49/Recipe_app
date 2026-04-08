import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../screens/recipe_detail_screen.dart';
import '../services/favorite_service.dart'; // ✅ MUST

class RecipeCard extends StatefulWidget {
  final String title;
  final double rating;
  final String image;

  const RecipeCard({
    super.key,
    required this.title,
    required this.rating,
    required this.image,
  });

  @override
  State<RecipeCard> createState() => _RecipeCardState();
}

class _RecipeCardState extends State<RecipeCard> {
  bool isFav = false;

  @override
  void initState() {
    super.initState();
    checkFav();
  }

  void checkFav() async {
    bool fav = await FavoriteService.isFavorite(widget.title);
    setState(() => isFav = fav);
  }

  void toggleFav() async {
    await FavoriteService.toggleFavorite({
      "title": widget.title,
      "image": widget.image,
      "rating": widget.rating,
    });

    checkFav();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(
              title: widget.title,
              image: widget.image,
              rating: widget.rating,
              videoUrl:
              "https://www.youtube.com/results?search_query=${widget.title}",
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 5)
          ],
        ),
        child: Row(
          children: [

            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: widget.image.isNotEmpty
                    ? widget.image
                    : "https://picsum.photos/200",
                width: 70,
                height: 70,
                fit: BoxFit.cover,
                placeholder: (_, _) =>
                    Container(color: Colors.grey[300]),
                errorWidget: (_, _, _) =>
                const Icon(Icons.image),
              ),
            ),

            const SizedBox(width: 12),

            // Title + Rating
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Colors.orange, size: 16),
                      Text(" ${widget.rating}"),
                    ],
                  )
                ],
              ),
            ),

            // ❤️ Favorite Button
            IconButton(
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: toggleFav,
            )
          ],
        ),
      ),
    );
  }
}