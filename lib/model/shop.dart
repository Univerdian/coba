import 'package:coba/model/food.dart';
import 'package:flutter/material.dart';

class Shop extends ChangeNotifier {
  final List<Food> _foodmenu = [
    Food(
      name: 'Salmon Sushi',
      price: 'Rp. 30.000,00',
      imagepath: 'assets/images/salmon_sushi.png',
      rating: '8.7',
      description:
          'Potongan lembut daging salmon segar yang disajikan di atas nasi Jepang beraroma cuka. Rasa gurih dan tekstur lembutnya berpadu sempurna dengan sedikit wasabi dan kecap asin, menciptakan sensasi segar yang memanjakan lidah.',
    ),
    Food(
      name: 'Salmon Eggs',
      price: 'Rp. 30.000,00',
      imagepath: 'assets/images/salmon_eggs.png',
      rating: '8.7',
      description:
          'Butiran telur salmon berwarna oranye terang dengan kilau alami. Meletus lembut di mulut, menghadirkan rasa asin khas laut yang kuat dan segar. Biasanya disajikan di atas nasi atau lembaran rumput laut.',
    ),
    Food(
      name: 'Tuna',
      price: 'Rp. 30.000,00',
      imagepath: 'assets/images/tuna.png',
      rating: '8.5',
      description:
          'Daging tuna merah yang kaya rasa dan bertekstur lembut. Disajikan mentah sebagai sushi atau sashimi, tuna memberikan cita rasa laut yang bersih dan sedikit manis, sangat cocok bagi pencinta seafood sejati.',
    ),
  ];

  //customer cart
  List<Food> _cart = [];

  //getter method
  List<Food> get foodmenu => _foodmenu;
  List<Food> get cart => _cart;

  //add to cart
  void addtocart(Food fooditem, int quantity) {
    for (int i = 0; i < quantity; i++) {
      _cart.add(fooditem);
    }
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    notifyListeners();
  }

  //remove
  void removeitem(Food food) {
    _cart.remove(food);
    notifyListeners();
  }
}
