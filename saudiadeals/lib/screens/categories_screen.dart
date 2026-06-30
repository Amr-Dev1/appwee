import 'package:flutter/material.dart';
import '../data/static_data.dart';
import '../data/favorites_data.dart';
import '../utils/colors.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String _selectedCategory = StaticData.categories.first;

  @override
  void initState() {
    super.initState();
    favoritesData.addListener(_updateState);
  }

  @override
  void dispose() {
    favoritesData.removeListener(_updateState);
    super.dispose();
  }

  void _updateState() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final displayProducts = StaticData.getProductsByCategory(_selectedCategory);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            'Explore Categories',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain),
          ),
        ),
        SizedBox(
          height: 50,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: StaticData.categories.length,
            itemBuilder: (context, index) {
              final cat = StaticData.categories[index];
              return CategoryCard(
                categoryName: cat,
                isSelected: _selectedCategory == cat,
                onTap: () {
                  setState(() {
                    _selectedCategory = cat;
                  });
                },
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: displayProducts.isEmpty
              ? const Center(child: Text('No products found in this category'))
              : GridView.builder(
                  padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: displayProducts.length,
                  itemBuilder: (context, index) {
                    final product = displayProducts[index];
                    return ProductCard(
                      product: product,
                      isFavorite: favoritesData.isFavorite(product),
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)));
                      },
                      onFavoriteToggle: () {
                        favoritesData.toggleFavorite(product);
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
