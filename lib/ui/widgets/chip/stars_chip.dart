// Widget to disaply a restaurant stars chip
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double averageStar;
  StarsChip({super.key, required this.averageStar});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(Icons.star),
      label: Text('${averageStar.toStringAsFixed(1)}')
    );
  }
}
