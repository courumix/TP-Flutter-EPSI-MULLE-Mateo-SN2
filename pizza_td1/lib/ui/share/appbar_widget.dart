import 'package:flutter/material.dart';
import 'package:pizza_td1/models/cart.dart';
import 'package:pizza_td1/ui/panier.dart';

class AppBarWidget 
    extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Cart _cart;

  
  @override
  //TODO : Implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
  
  const AppBarWidget(this.title, this._cart, {super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      actions: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Panier(_cart),
              )
            );
          },
          icon: Icon(Icons.shopping_cart),
        )
      ],
    );
  }
}