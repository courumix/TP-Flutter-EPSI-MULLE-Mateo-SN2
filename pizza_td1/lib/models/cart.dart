import 'package:pizza_td1/models/pizza.dart';

class CartItem {
  final Pizza pizza;
  int quantity;
  CartItem(this.pizza, [this.quantity = 1]);
  bool isSamePizza(Pizza other) {
    return pizza.id == other.id &&
           pizza.pate == other.pate &&
           pizza.taille == other.taille &&
           pizza.sauce == other.sauce;
  }
}

class Cart {
  final List<CartItem> _items = [];
  int totalItems() => _items.length;
  CartItem getCartItem(int index) => _items[index];
  int findCartItemIndex(Pizza pizza) {
    return _items.indexWhere((item) => item.isSamePizza(pizza));
  }

  void addProduct(Pizza pizza) {
    Pizza pizzaCopy = Pizza(
      pizza.id,
      pizza.title,
      pizza.garniture,
      pizza.image,
      pizza.price,
    )
      ..pate = pizza.pate
      ..taille = pizza.taille
      ..sauce = pizza.sauce;

    int index = findCartItemIndex(pizzaCopy);
    if (index == -1) {
      _items.add(CartItem(pizzaCopy));
    } else {
      _items[index].quantity++;
    }
  }

  void removeProduct(Pizza pizza) {
    int index = findCartItemIndex(pizza);
    if (index != -1) {
      _items.removeAt(index);
    }
  }
}