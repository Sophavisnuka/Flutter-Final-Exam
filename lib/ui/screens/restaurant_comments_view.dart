// YOUR CODE
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';
import '../../models/restaurant.dart';

class RestaurantComment extends StatefulWidget {
  const RestaurantComment({super.key, required this.restaurant});
  final Restaurant restaurant;

  @override
  State<RestaurantComment> createState() => _RestaurantCommentState();
}

class _RestaurantCommentState extends State<RestaurantComment> {

  @override
  Widget build(BuildContext context) {

    void onShowForm() async {
      final result = await showModalBottomSheet(
        context: context, 
        builder: (ctx) => RestaurantCommentsForm(),
      );
      
      if (result != null) {
        setState(() {
          widget.restaurant.comment!.add(result);
        });
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Comment'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:  onShowForm,
        child: Icon(Icons.add)
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(15),
              color: Colors.lightGreen,
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    widget.restaurant.name,
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    widget.restaurant.address,
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RestaurantTypeChip(restaurant: widget.restaurant),
                      SizedBox(width: 10,),
                      ChipCard(restaurant: widget.restaurant),
                    ],
                  )
                ],
              ),
            ),
            Expanded(
              child: widget.restaurant.comment == null || widget.restaurant.comment!.isEmpty
                ? Center(
                    child: Text(
                      'No comments yet. Add one!',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  )
                : ListView.builder(
                    itemCount: widget.restaurant.comment!.length,
                    itemBuilder: (context, index) {
                      final commentItem = widget.restaurant.comment![index];
                      return Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(15),
                        margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 3,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Chip(
                              label: Text('${commentItem.star}'),
                              avatar: Icon(Icons.star, size: 18),
                            ),
                            SizedBox(height: 8),
                            Text(
                              commentItem.feedback,
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      );
                    }
                  )
            ),
          ],
        ),
      ),
    );
  }
}