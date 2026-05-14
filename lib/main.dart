import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/coffee_provider.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CoffeeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
        ),

        scaffoldBackgroundColor:
            const Color(0xffF8F5F2),

        // ✅ AppBar Theme
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
          elevation: 4,
        ),

        // ✅ Card Theme
        cardTheme: CardThemeData(
          elevation: 5,

          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(20),
          ),

          margin: const EdgeInsets.all(10),
        ),

        // ✅ Text Theme
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.brown,
          ),

          bodyMedium: TextStyle(
            fontSize: 16,
          ),
        ),

        // ✅ Button Theme
        elevatedButtonTheme:
            ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.brown,
            foregroundColor: Colors.white,

            padding:
                const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),

            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(15),
            ),
          ),
        ),
      ),

      home: MainScreen(),
    );
  }
}