import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String title;
  final String excerpt;
  final String? imageUrl;
  final bool showFullText;

  const PostCard({
    super.key,
    required this.title,
    required this.excerpt,
    this.imageUrl,
    this.showFullText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (imageUrl != null)
            Image.network(
              imageUrl!,
              width: double.infinity,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          if (excerpt.isNotEmpty)
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
              child: Text(
                excerpt,
                maxLines: showFullText ? null : 3,
                overflow: showFullText
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}
