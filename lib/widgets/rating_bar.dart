import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class RatingBar extends StatelessWidget {
  final double rating;   // 0.0 – 5.0
  final double size;

  const RatingBar({super.key, required this.rating, this.size = 16});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final full  = i < rating.floor();
        final half  = !full && (rating - i) >= 0.5;
        return Icon(
          full ? Icons.star : half ? Icons.star_half : Icons.star_border,
          color: AppColors.star,
          size: size,
        );
      }),
    );
  }
}

class RatingBarInput extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const RatingBarInput({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final filled = i < value;
        return GestureDetector(
          onTap: () => onChanged(i + 1.0),
          child: Icon(
            filled ? Icons.star : Icons.star_border,
            color: AppColors.star,
            size: 36,
          ),
        );
      }),
    );
  }
}