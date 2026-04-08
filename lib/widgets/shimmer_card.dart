import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';


class ShimmerCard extends StatelessWidget {
  const ShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(width: 70, height: 70, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Container(height: 20, color: Colors.white),
            )
          ],
        ),
      ),
    );
  }
}