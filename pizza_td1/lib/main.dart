import 'package:flutter/material.dart';
import 'package:pizza_td1/models/cart.dart';
import 'package:pizza_td1/models/menu.dart';
import 'package:pizza_td1/ui/pizza_list.dart';
import 'package:pizza_td1/ui/share/appbar_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Pizzeria",
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
          ),
        ),
        primarySwatch: Colors.blue
      ),
      home: MyHomePage(title: "Notre Pizzeria"),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String title;
  final Cart _cart;

  MyHomePage({required this.title, super.key}) :
    _cart = Cart();

final List<Menu> _menus = [
  Menu(1, "Entrées", "entree.png", Colors.lightGreen),
  Menu(2, "Pizzas", "pizza.png", Colors.redAccent),
  Menu(3, "Desserts", "dessert.png", Colors.brown),
  Menu(4, "Boissons", "boisson.png", Colors.lightBlue)
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBarWidget(title, _cart),
        body: Center(
          child: ListView.builder(
            itemCount: _menus.length,
            itemBuilder: (context, index) => InkWell(
              onTap: () {
                switch (_menus[index].type){
                  case 2:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PizzaList(_cart)),
                    );
                    break;
                }
              },
              child: _buildRow(_menus[index]),
            ),
            itemExtent: 180,
          ),
        ),
      );
  }
}

_buildRow (Menu menu){
  return Container(
    height: 180,
    decoration: BoxDecoration(
      color: menu.color,
      borderRadius: BorderRadius.all(Radius.circular(20)),
    ),
    margin: EdgeInsets.all(4),
    child: Column(
      children: <Widget>[
        Expanded(
          child: Image.asset("assets/images/menus/${menu.image}",
          fit: BoxFit.fitWidth,
          ),
        ),
        Container(
          height: 50,
          child: Center(
            child: Text(
              menu.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: "roboto",
                fontSize: 28,
              ),
            ),
          ),
        )
      ],
    ),
  );
}