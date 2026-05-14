import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/coffee_provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoffeeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Coffee Shop ☕"),
      ),

      body: ListView.builder(
        itemCount: provider.coffees.length,

        itemBuilder: (context, index) {
          final coffee = provider.coffees[index];

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),

              child: Row(
                children: [

                  // ☕ Icon
                  CircleAvatar(
                    radius: 30,
                    backgroundColor:
                        Colors.brown.shade200,

                    child: Icon(
                      Icons.coffee,
                      size: 30,
                      color: Colors.brown,
                    ),
                  ),

                  SizedBox(width: 15),

                  // ☕ Product Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          coffee.name,

                          style: Theme.of(context)
                              .textTheme
                              .titleMedium,
                        ),

                        SizedBox(height: 5),

                        Text(
                          "\$${coffee.price}",
                        ),
                      ],
                    ),
                  ),

                  // ❤️ Favorite Button
                  IconButton(
                    icon: Icon(
                      coffee.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,

                      color: Colors.red,
                    ),

                    onPressed: () {
                      provider.toggleFavorite(
                          coffee);
                    },
                  ),

                  // 🛒 Cart Button
                  IconButton(
                    icon:
                        Icon(Icons.shopping_cart),

                    onPressed: () {
                      provider.addToCart(coffee);

                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        SnackBar(
                          content: Text(
                            "${coffee.name} added to cart",
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}