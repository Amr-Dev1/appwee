import 'package:flutter/material.dart';
import '../data/static_data.dart';
import '../data/favorites_data.dart';
import '../utils/colors.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    final deals = StaticData.getDealProducts();
    final allProducts = StaticData.products;

    return ListView(
      padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 10,
          bottom: 100), // bottom padding for nav bar
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hello there,',
                  style:
                      TextStyle(fontSize: 16, color: AppColors.textSecondary),
                ),
                Text(
                  'What are you\nlooking for today?',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(height: 1.2),
                ),
              ],
            ),
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.person, color: AppColors.primary),
            )
          ],
        ),
        const SizedBox(height: 30),

        // Featured Deal Section - Creative Layout
        if (deals.isNotEmpty)
          GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          ProductDetailsScreen(product: deals.first)));
            },
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: AppColors.primary,
                image: DecorationImage(
                  image: NetworkImage(deals.first.imageUrl),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.4), BlendMode.darken),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('Mega Deal',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      deals.first.title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Shop Now ->',
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.8), fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ),

        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Trending Now',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textMain),
            ),
            Text(
              'View All',
              style: TextStyle(
                  color: AppColors.textSecondary.withOpacity(0.7),
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Grid View of objects
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: allProducts.length > 4 ? 4 : allProducts.length,
          itemBuilder: (context, index) {
            final product = allProducts[index];
            return ProductCard(
              product: product,
              isFavorite: favoritesData.isFavorite(product),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailsScreen(product: product)));
              },
              onFavoriteToggle: () {
                favoritesData.toggleFavorite(product);
              },
            );
          },
        ),
      ],
    );
  }
}
