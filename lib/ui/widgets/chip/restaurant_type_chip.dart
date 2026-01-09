// Widget to disaply a restaurant type chip
import 'package:flutter/material.dart';
import '../../../models/restaurant_type.dart';

class RestaurantTypeChip extends StatelessWidget {
  final RestaurantType type;
  RestaurantTypeChip({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: type.color,
      label: Text(
        type.name.toUpperCase(),
        style: TextStyle(color: Colors.black),
      ),
    );
  }
}
