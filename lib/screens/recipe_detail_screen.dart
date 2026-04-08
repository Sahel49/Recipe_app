import 'package:flutter/material.dart';
import 'package:recipeapp/screens/youtube_screen.dart';


class DetailScreen extends StatelessWidget {
  final String title;
  final String image;
  final double rating;
  final String videoUrl; // ✅ NEW

  const DetailScreen({
    super.key,
    required this.title,
    required this.image,
    required this.rating,
    required this.videoUrl, // ✅ REQUIRED
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          // 🔥 Top Image + Back Button
          Stack(
            children: [
              Image.network(
                image.isNotEmpty
                    ? image
                    : "https://picsum.photos/400",
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,

                // ✅ error fix
                errorBuilder: (context, error, stackTrace) {
                  return Image.network(
                    "https://www.youtube.com/shorts/fs6rZPy_h_Y",
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  );
                },
              ),

              Positioned(
                top: 40,
                left: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ],
          ),

          // 🔥 Bottom Content
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // 🔥 Title + Rating
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.orange),
                          Text(" $rating"),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Info Row
                  Row(
                    children: const [
                      Icon(Icons.timer, size: 18, color: Colors.grey),
                      SizedBox(width: 5),
                      Text("20 mins"),
                      SizedBox(width: 15),
                      Icon(Icons.local_fire_department,
                          size: 18, color: Colors.grey),
                      SizedBox(width: 5),
                      Text("100 Cal"),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Ingredients
                  const Text(
                    "Ingredients",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  // 🔥 Scrollable ingredients
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        ingredientItem("Rice"),
                        ingredientItem("Shrimp"),
                        ingredientItem("Squid"),
                        ingredientItem("Sauce"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Description
                  const Text(
                    "Description",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Enjoy the delicious recipe with amazing flavors. "
                        "Perfect for your meal anytime.",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const Spacer(),

                  // 🔥 Watch Video Button (DYNAMIC)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              YouTubeView(videoUrl: videoUrl),
                        ),
                      );
                    },
                    child: const Text("Watch Video"),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  // 🔥 Ingredient Widget
  Widget ingredientItem(String name) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Column(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey[200],
            child: const Icon(Icons.fastfood, color: Colors.orange),
          ),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}