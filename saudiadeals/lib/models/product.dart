class Product {
  final String id;
  final String title;
  final String description;
  final String category;
  final String imageUrl;
  final double oldPrice;
  final double currentPrice;
  final double rating;
  final bool isDeal;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imageUrl,
    required this.oldPrice,
    required this.currentPrice,
    required this.rating,
    this.isDeal = false,
  });

  double get discountPercentage {
    if (oldPrice == 0) return 0;
    return ((oldPrice - currentPrice) / oldPrice * 100).roundToDouble();
  }
}
