import 'package:final_exam/models/restaurant_type.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/chip/stars_chip.dart';
import '../widgets/chip/restaurant_type_chip.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;

  List<Restaurant> get filterKhmerResturant {
    if (isChecked) {
      return widget.restaurants
          .where((e) => e.type == RestaurantType.khmer)
          .toList();
    }
    return widget.restaurants;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
                Text('Show only Khmer restaurant'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.restaurants.length,
              itemBuilder: (context, index) {
                final restaurant = filterKhmerResturant[index];
                final restaurantStarCount = restaurant.comments.length;
                final averageStar = restaurantStarCount > 0
                    ? restaurant.comments.fold<double>(
                            0,
                            (sum, s) => sum + s.stars,
                          ) /
                          restaurantStarCount
                    : 0.00;
                return Card(
                  child: ListTile(
                    title: Text(restaurant.name),
                    subtitle: Row(
                      children: [
                        StarsChip(averageStar: averageStar),
                        SizedBox(width: 10),
                        RestaurantTypeChip(type: restaurant.type),
                      ],
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              RestaurantCommentsView(restaurant: restaurant),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ), // YOUR CODE
    );
  }
}
