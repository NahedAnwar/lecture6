class Coffee {
  final String name;
  final double price;
  bool isFavorite;
  int quantity;

  Coffee({
    required this.name,
    required this.price,
    this.isFavorite = false,
    this.quantity = 0,
  });
}