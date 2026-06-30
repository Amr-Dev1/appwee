import 'package:flutter/material.dart';
import '../data/static_data.dart';
import '../data/favorites_data.dart';
import '../models/product.dart';
import '../utils/colors.dart';
import '../widgets/product_card.dart';
import '../widgets/custom_search_bar.dart';
import 'product_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _searchResults = StaticData.products;
    favoritesData.addListener(_updateState);
  }

  @override
  void dispose() {
    _searchController.dispose();
    favoritesData.removeListener(_updateState);
    super.dispose();
  }

  void _updateState() {
    if (mounted) setState(() {});
  }

  void _onSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchResults = StaticData.products;
      });
      return;
    }
    
    setState(() {
      _searchResults = StaticData.products.where((product) {
        return product.title.toLowerCase().contains(query.toLowerCase()) || 
               product.category.toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: CustomSearchBar(
            controller: _searchController,
            onChanged: _onSearch,
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            'Search Results',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textMain),
          ),
        ),
        Expanded(
          child: _searchResults.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 80, color: AppColors.textSecondary),
                      SizedBox(height: 16),
                      Text('No items found matching your search.', style: TextStyle(color: AppColors.textMain, fontSize: 16)),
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
                  itemCount: _searchResults.length,
                  itemBuilder: (context, index) {
                    final product = _searchResults[index];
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
