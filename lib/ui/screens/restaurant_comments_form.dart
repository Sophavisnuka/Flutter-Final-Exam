// YOUR CODE
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {

  static const defaultRating = 0;
  final _feedbackController = TextEditingController();
  int _starRating = defaultRating;

  @override
  void initState() {
    super.initState();
    _feedbackController.text = '';
  }

  @override
  void dispose() {
    super.dispose();
    _feedbackController.dispose();
  }

  void onSubmit() {
    RestaurantComment restaurantComment = RestaurantComment(
      feedback: _feedbackController.text, 
      star: _starRating
    );
    Navigator.of(context).pop(restaurantComment);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      height: 350,
      child: Column(
        children: [
          Text('Add Comment', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          // Star Rating Widget
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return Icon(
                Icons.star,
                size: 40,
                color: index < _starRating ? Colors.amber : Colors.grey,
              );
            }),
          ),
          SizedBox(height: 20),
          DropdownButtonFormField<int>(
            decoration: InputDecoration(
              labelText: 'Rating',
            ),
            items: [
              for(int i = 0; i <= 5; i++) 
                DropdownMenuItem<int>(
                  value: i,
                  child: Text('$i'),
                )
            ], 
            onChanged: (value) {
              if(value != null) {
                setState(() {
                  _starRating = value;
                });
              }
            }
          ),
          SizedBox(height: 20),
          TextField(
            maxLength: 50,
            controller: _feedbackController,
            decoration: InputDecoration(
              labelText: 'Any feedback?',
              
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: onSubmit,
            child: Text('Comment'),
          ),
        ],
      ),
    );
  }
}