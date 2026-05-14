import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/coffee_provider.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoffeeProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Cart 🛒")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: provider.cart.map((coffee) {
                return ListTile(
                  title: Text(coffee.name),
                  subtitle:
                      Text("Qty: ${coffee.quantity}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () {
                          provider.removeFromCart(coffee);
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () {
                          provider.addToCart(coffee);
                        },
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          Text("Total: \$${provider.totalPrice}"),
        ],
      ),
    );
  }
}