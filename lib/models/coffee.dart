class Coffee {
  final String id;
  final String title;
  final String description;
  final String image;
  final List<String> ingredients;
  final double price;
  final double rating;

  Coffee({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.ingredients,
    required this.price,
    required this.rating,
  });

  factory Coffee.fromJson(Map<String, dynamic> json) {
    return Coffee(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      ingredients: List<String>.from(json['ingredients'] ?? []),
      price: (json['price'] ?? 0.0).toDouble(),
      rating: (json['rating'] ?? 0.0).toDouble(),
    );
  }
}