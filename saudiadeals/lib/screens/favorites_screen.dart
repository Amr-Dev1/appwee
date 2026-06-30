import 'package:flutter/material.dart';
import '../data/favorites_data.dart';
import '../utils/colors.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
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
    final favorites = favoritesData.favorites;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            'Your Wishlist',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain),
          ),
        ),
        Expanded(
          child: favorites.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.favorite_border, size: 80, color: AppColors.accent),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Your Wishlist is Empty',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textMain),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Explore deals and add them to your wishlist.',
                        style: TextStyle(color: AppColors.textSecondary.withOpacity(0.8)),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final product = favorites[index];
                    return ProductCard(
                      product: product,
                      isFavorite: true,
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
