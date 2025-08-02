class FoodItem {
  final String id;
  final String image;
  final String name;
  final double price;
  final double rating;
  final String description;
  final String category;

  const FoodItem({
    required this.id,
    required this.image,
    required this.name,
    required this.price,
    required this.rating,
    required this.description,
    required this.category,
  });

  FoodItem copyWith({
    String? id,
    String? image,
    String? name,
    double? price,
    double? rating,
    String? description,
    String? category,
  }) {
    return FoodItem(
      id: id ?? this.id,
      image: image ?? this.image,
      name: name ?? this.name,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      description: description ?? this.description,
      category: category ?? this.category,
    );
  }
}

class Category {
  final String id;
  final String name;
  final String icon;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
  });
}
