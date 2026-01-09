import 'restaurant_comment.dart';
import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  List<RestaurantComment>? comment;

  Restaurant({required this.name, required this.address, required this.type, this.comment});
}
