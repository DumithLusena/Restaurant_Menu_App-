import '../models/food_item.dart';

class SampleData {
  static const List<Category> categories = [
    Category(id: 'all', name: 'All', icon: '🍽️'),
    Category(id: 'starters', name: 'Starters', icon: '🥗'),
    Category(id: 'main', name: 'Main Course', icon: '🍛'),
    Category(id: 'desserts', name: 'Desserts', icon: '🍮'),
    Category(id: 'drinks', name: 'Drinks', icon: '🥥'),
  ];

  static const List<FoodItem> foodItems = [
    // Starters
    FoodItem(
      id: '1',
      image: 'https://cdn.pixabay.com/photo/2021/05/29/01/57/chinese-cutlet-6292327_1280.jpg',
      name: 'Fish Cutlet',
      price: 5.50,
      rating: 4.7,
      description: 'Crispy deep-fried balls filled with spicy fish and potato mix.',
      category: 'starters',
    ),
    FoodItem(
      id: '2',
      image: 'https://cdn.pixabay.com/photo/2021/06/02/01/37/pol-roti-6303130_1280.jpg',
      name: 'Pol Roti and Lunu Miris',
      price: 4.99,
      rating: 4.6,
      description: 'Traditional Sri Lankan coconut flatbread served with spicy onion chili sambol (Lunu Miris).',
      category: 'starters',
    ),
    FoodItem(
      id: '3',
      image: 'https://cdn.pixabay.com/photo/2021/06/03/01/37/parippu-vada-6305692_1280.jpg',
      name: 'Parippu Vada',
      price: 6.00,
      rating: 4.5,
      description: 'Crispy and savory deep-fried lentil fritters, a popular Sri Lankan snack.',
      category: 'starters',
    ),

    // Main Course
    FoodItem(
      id: '4',
      image: 'https://cdn.pixabay.com/photo/2021/06/02/01/36/rice-6303122_1280.jpg',
      name: 'Rice & Curry',
      price: 12.99,
      rating: 4.9,
      description: 'Steamed rice with chicken curry, potato, salad, and vegetables.',
      category: 'main',
    ),
    FoodItem(
      id: '5',
      image: 'https://cdn.pixabay.com/photo/2021/06/02/01/35/indiappa-6303118_1280.jpg',
      name: 'String Hoppers & Kiri Hodi',
      price: 9.99,
      rating: 4.8,
      description: 'Soft string hoppers served with coconut milk gravy and pol sambol.',
      category: 'main',
    ),
    FoodItem(
      id: '6',
      image: 'https://cdn.pixabay.com/photo/2019/09/09/22/19/rice-with-seafood-4464793_1280.jpg',
      name: 'Seafood Fried Rice',
      price: 14.99,
      rating: 4.7,
      description: 'Sri Lankan-style seafood fried rice served with chili paste.',
      category: 'main',
    ),
    FoodItem(
      id: '7',
      image: 'https://cdn.pixabay.com/photo/2021/06/08/01/27/kottu-6319358_1280.jpg',
      name: 'Chicken Kottu',
      price: 10.99,
      rating: 4.8,
      description: 'Chopped godamba roti stir-fried with chicken, egg, and vegetables.',
      category: 'main',
    ),

    // Desserts
    FoodItem(
      id: '8',
      image: 'https://media.istockphoto.com/id/2175565041/photo/watalappam-sri-lankan-coconut-custard-pudding.jpg?s=2048x2048&w=is&k=20&c=YQrajvUF6sbgfkjsMuny6kwHTgt08MONXX4HOGReSPc=',
      name: 'Watalappan',
      price: 5.50,
      rating: 4.9,
      description: 'Rich coconut custard pudding made with jaggery, eggs, and spices.',
      category: 'desserts',
    ),
    FoodItem(
      id: '9',
      image: 'https://images.pexels.com/photos/12322407/pexels-photo-12322407.jpeg',
      name: 'Custard Pudding',
      price: 4.00,
      rating: 4.6,
      description: 'Creamy custard pudding topped with luscious kithul treacle – a local favorite dessert.',
      category: 'desserts',
    ),
    FoodItem(
      id: '10',
      image: 'https://images.pexels.com/photos/12425675/pexels-photo-12425675.jpeg',
      name: 'Ice Cream',
      price: 3.50,
      rating: 4.4,
      description: 'Creamy scoops of vanilla and chocolate ice cream served in bowls – perfect for a sweet treat.',
      category: 'desserts',
    ),

    // Drinks
    FoodItem(
      id: '11',
      image: 'https://images.pexels.com/photos/20944085/pexels-photo-20944085.jpeg',
      name: 'King Coconut',
      price: 2.99,
      rating: 4.8,
      description: 'Chilled king coconut water — refreshing and naturally sweet.',
      category: 'drinks',
    ),
    FoodItem(
      id: '12',
      image: 'https://cdn.pixabay.com/photo/2014/01/15/09/48/iced-coffee-245474_1280.jpg',
      name: 'Iced Milo',
      price: 3.99,
      rating: 4.7,
      description: 'Sri Lanka’s favorite chocolate malt drink, served chilled.',
      category: 'drinks',
    ),
    FoodItem(
      id: '13',
      image: 'https://cdn.pixabay.com/photo/2016/10/14/18/21/tee-1740871_1280.jpg',
      name: 'Plain Tea',
      price: 1.50,
      rating: 4.3,
      description: 'Traditional Sri Lankan black tea served hot without milk or sugar.',
      category: 'drinks',
    ),
  ];

  static List<FoodItem> getFoodItemsByCategory(String categoryId) {
    if (categoryId == 'all') {
      return List.from(foodItems);
    }
    return foodItems.where((item) => item.category == categoryId).toList();
  }

  static List<FoodItem> searchFoodItems(String query) {
    if (query.isEmpty) return List.from(foodItems);

    final lowercaseQuery = query.toLowerCase();
    return foodItems.where((item) {
      return item.name.toLowerCase().contains(lowercaseQuery) ||
          item.description.toLowerCase().contains(lowercaseQuery) ||
          item.category.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }
}
