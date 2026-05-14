import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/coffee_provider.dart';

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<CoffeeProvider>().favorites;

    return Scaffold(
      appBar: AppBar(title: Text("Favorites ❤️")),
      body: ListView(
        children: favorites.map((coffee) {
          return ListTile(
            title: Text(coffee.name),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () {
                context.read<CoffeeProvider>()
                    .toggleFavorite(coffee);
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}