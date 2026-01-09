// Widget to disaply a restaurant stars chip
import 'package:final_exam/models/restaurant.dart';
import 'package:flutter/material.dart';
class ChipCard extends StatelessWidget {
  const ChipCard({
    super.key,
    required this.restaurant
  });
  final Restaurant restaurant;
  
  double get averageRating {
    if (restaurant.comment == null || restaurant.comment!.isEmpty) {
      return 0.0;
    }
    double total = 0;
    for (var comment in restaurant.comment!) {
      total += comment.star;
    }
    return total / restaurant.comment!.length;
  }
  
  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(averageRating.toStringAsFixed(1)),
      avatar: Icon(Icons.star, size: 18),
    );
  }
}
