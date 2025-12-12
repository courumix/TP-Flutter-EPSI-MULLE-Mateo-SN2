import 'package:flutter/material.dart';
import 'package:pizza_td1/models/cart.dart';

class Panier extends StatefulWidget {
  final Cart _cart;
  const Panier(this._cart, {super.key});

  @override
  State<Panier> createState() => _PanierState();
}

class _PanierState extends State<Panier> {
  double getTotal() {
    double total = 0;
    for (int i = 0; i < widget._cart.totalItems(); i++) {
      final item = widget._cart.getCartItem(i);
      total += item.pizza.total * item.quantity;
    }
    return total;
  }

  void incrementQuantity(CartItem item) {
    setState(() {
      widget._cart.addProduct(item.pizza);
    });
  }

  void decrementQuantity(CartItem item) {
    setState(() {
      if (item.quantity > 1) {
        item.quantity--;
      } else {
        widget._cart.removeProduct(item.pizza);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mon panier"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget._cart.totalItems(),
              itemBuilder: (context, index) {
                return _buildItem(widget._cart.getCartItem(index));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "${getTotal().toStringAsFixed(2)} €",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: Text("Valider"),
                onPressed: () {
                  print("Valider");
                },
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildItem(CartItem cartItem) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[200],
                image: DecorationImage(
                  image: AssetImage("assets/images/pizzas/${cartItem.pizza.image}"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cartItem.pizza.title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text("Prix: ${cartItem.pizza.total.toStringAsFixed(2)} €"),
                  Text(
                    "Sous-total: ${(cartItem.pizza.total * cartItem.quantity).toStringAsFixed(2)} €",
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.remove),
                  onPressed: () => decrementQuantity(cartItem),
                ),
                Text("${cartItem.quantity}"),
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () => incrementQuantity(cartItem),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
