import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {
      "name": "Hot Coffee",
      "icon": Icons.local_cafe,
    },
    {
      "name": "Cold Coffee",
      "icon": Icons.coffee,
    },
    {
      "name": "Desserts",
      "icon": Icons.cake,
    },
    {
      "name": "Snacks",
      "icon": Icons.fastfood,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Categories"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.brown.shade100,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 5,
                    offset: Offset(2, 3),
                    color: Colors.black12,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    category["icon"],
                    size: 50,
                    color: Colors.brown,
                  ),
                  SizedBox(height: 10),
                  Text(
                    category["name"],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}