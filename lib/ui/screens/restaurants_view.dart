import 'package:final_exam/models/restaurant_type.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../theme.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {

  bool isChecked = false;
  
  List<Restaurant> get displayedRestaurants {
    if (isChecked) {
      return widget.restaurants.where((restaurant) => restaurant.type == RestaurantType.khmer).toList();
    }
    return widget.restaurants;
  }
  @override
  Widget build(BuildContext context) {
    // if (result.)
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      // YOUR CODE
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: isChecked, 
                  onChanged: (bool? checked) {
                    setState(() {
                      isChecked = checked!;
                    });
                  }
                ),
                SizedBox(width: 15,),
                Text('Show only khmer restaurants'),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: displayedRestaurants.length,
                itemBuilder: (context, index) => 
                  GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RestaurantComment(restaurant: widget.restaurants[index],)
                        ),
                      );
                      setState(() {
                        // Rebuild to reflect any changes to restaurant comments
                      });
                    },
                    child: RestaurantCard(restaurant: displayedRestaurants[index]),
                  )
              ),
            )
          ],
        ),
      ),
    );
  }
}

class RestaurantCard extends StatelessWidget {
  const RestaurantCard({
    super.key,
    required this.restaurant
  });

  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.symmetric(vertical: 10),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.lightGreen,
        borderRadius: BorderRadius.circular(15)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(restaurant.name, style: TextStyle(color: Colors.white),),
          SizedBox(height: 5),
          Row(
            children: [
              ChipCard(restaurant: restaurant),
              SizedBox(width: 10,),
              RestaurantTypeChip(restaurant: restaurant)
            ],
          ),
        ],
      ),
    );
  }
}