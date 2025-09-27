import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/auth_service.dart';
import 'package:myapp/cart_provider.dart';
import 'package:myapp/product.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final authService = AuthService();
  String _searchQuery = '';
  String? _selectedCategory;

  final List<Product> _allProducts = [
    Product(id: '1', name: "Stylish Sunglasses", price: 25.00, imageUrl: "https://picsum.photos/id/10/200/300", category: "Accessories", description: "Protect your eyes with these stylish sunglasses."),
    Product(id: '2', name: "Leather Wallet", price: 45.00, imageUrl: "https://picsum.photos/id/1015/200/300", category: "Accessories", description: "A classic leather wallet with multiple compartments."),
    Product(id: '3', name: "Sleek Water Bottle", price: 15.00, imageUrl: "https://picsum.photos/id/1025/200/300", category: "Home Goods", description: "Stay hydrated with this sleek and modern water bottle."),
    Product(id: '4', name: "Wireless Headphones", price: 80.00, imageUrl: "https://picsum.photos/id/1039/200/300", category: "Electronics", description: "Enjoy high-quality sound with these wireless headphones."),
    Product(id: '5', name: "Minimalist Watch", price: 120.00, imageUrl: "https://picsum.photos/id/1074/200/300", category: "Accessories", description: "A stylish and minimalist watch for any occasion."),
    Product(id: '6', name: "Denim Jacket", price: 75.00, imageUrl: "https://picsum.photos/id/102/200/300", category: "Apparel", description: "A classic denim jacket that never goes out of style."),
    Product(id: '7', name: "Laptop Backpack", price: 55.00, imageUrl: "https://picsum.photos/id/145/200/300", category: "Accessories", description: "A durable and spacious backpack for your laptop and other essentials."),
    Product(id: '8', name: "Coffee Maker", price: 95.00, imageUrl: "https://picsum.photos/id/225/200/300", category: "Home Goods", description: "Brew the perfect cup of coffee every morning."),
  ];

  List<Product> get _filteredProducts {
    List<Product> products = _allProducts;
    if (_searchQuery.isNotEmpty) {
      products = products
          .where((product) =>
              product.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    if (_selectedCategory != null) {
      products = products
          .where((product) => product.category == _selectedCategory)
          .toList();
    }
    return products;
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final categories = _allProducts.map((p) => p.category).toSet().toList();


    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              context.go('/cart');
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.signOut();
              context.go('/');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                labelText: "Search",
                hintText: "Search for products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: const Text("All"),
                    selected: _selectedCategory == null,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = null;
                      });
                    },
                  ),
                ),
                ...categories.map((category) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: _selectedCategory == category,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = selected ? category : null;
                        });
                      },
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
              ),
              itemCount: _filteredProducts.length,
              itemBuilder: (context, index) {
                final product = _filteredProducts[index];
                return Card(
                  elevation: 3.0,
                  child: InkWell(
                    onTap: () {
                      context.go('/product/${product.id}');
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Center(
                            child: Image.network(
                              product.imageUrl,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.error, color: Colors.red, size: 50);
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            product.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            onPressed: () {
                              cart.add(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${product.name} added to cart.'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                            child: const Text('Add to Cart'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
