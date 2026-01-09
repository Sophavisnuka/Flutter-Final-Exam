// Widget to disaply a restaurant type chip
import 'package:final_exam/models/restaurant.dart';
import 'package:flutter/material.dart';
class RestaurantTypeChip extends StatelessWidget {
  const RestaurantTypeChip({super.key, required this.restaurant});

  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: restaurant.type.color,
      label: Text(restaurant.type.toString().split('.')[1], style: TextStyle(color: Colors.white),)
    );
  }
}