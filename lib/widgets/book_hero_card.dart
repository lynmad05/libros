import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/book.dart';
import 'rating_bar.dart';

class BookHeroCard extends StatelessWidget {
  final Book book;

  const BookHeroCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withOpacity(0.4),
              blurRadius: 16, offset: const Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 24),
          // Portada
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: book.coverUrl != null && book.coverUrl!.isNotEmpty
                ? Image.network(book.coverUrl!, width: 90, height: 130,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _fallback())
                : _fallback(),
          ),
          const SizedBox(width: 20),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('DESTACADO',
                    style: TextStyle(color: Colors.white70, fontSize: 11,
                        letterSpacing: 1.5)),
                const SizedBox(height: 6),
                Text(book.title,
                    maxLines: 2, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 18,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(book.author,
                    style: const TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 8),
                RatingBar(rating: book.rating, size: 16),
              ],
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }

  Widget _fallback() => Container(
    width: 90, height: 130,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.15),
      borderRadius: BorderRadius.circular(12),
    ),
    child: const Icon(Icons.auto_stories, color: Colors.white, size: 40),
  );
}