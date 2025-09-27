import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/cart_screen.dart';
import 'package:myapp/home_screen.dart';
import 'package:myapp/product.dart';
import 'package:myapp/product_detail_screen.dart';
import 'package:myapp/signin_screen.dart';
import 'package:myapp/signup_screen.dart';
import 'package:myapp/welcome_screen.dart';

final GoRouter router = GoRouter(
  routes: <GoRoute>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) =>
          const WelcomeScreen(),
    ),
    GoRoute(
      path: '/signin',
      builder: (BuildContext context, GoRouterState state) =>
          const SignInScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (BuildContext context, GoRouterState state) =>
          const SignUpScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (BuildContext context, GoRouterState state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/cart',
      builder: (BuildContext context, GoRouterState state) => const CartScreen(),
    ),
    GoRoute(
      path: '/product/:id',
      builder: (BuildContext context, GoRouterState state) {
        final productId = state.pathParameters['id']!;
        // This is a simplified example. In a real app, you would fetch the product
        // from a data source based on the ID.
        final product = _getProductById(productId);
        return ProductDetailScreen(product: product);
      },
    ),
  ],
);

// Helper function to find a product by ID (replace with your actual data logic)
Product _getProductById(String id) {
  final List<Product> allProducts = [
    Product(id: '1', name: "Stylish Sunglasses", price: 25.00, imageUrl: "https://picsum.photos/id/10/200/300", category: "Accessories", description: "Protect your eyes with these stylish sunglasses."),
    Product(id: '2', name: "Leather Wallet", price: 45.00, imageUrl: "https://picsum.photos/id/1015/200/300", category: "Accessories", description: "A classic leather wallet with multiple compartments."),
    Product(id: '3', name: "Sleek Water Bottle", price: 15.00, imageUrl: "https://picsum.photos/id/1025/200/300", category: "Home Goods", description: "Stay hydrated with this sleek and modern water bottle."),
    Product(id: '4', name: "Wireless Headphones", price: 80.00, imageUrl: "https://picsum.photos/id/1039/200/300", category: "Electronics", description: "Enjoy high-quality sound with these wireless headphones."),
    Product(id: '5', name: "Minimalist Watch", price: 120.00, imageUrl: "https://picsum.photos/id/1074/200/300", category: "Accessories", description: "A stylish and minimalist watch for any occasion."),
    Product(id: '6', name: "Denim Jacket", price: 75.00, imageUrl: "https://picsum.photos/id/102/200/300", category: "Apparel", description: "A classic denim jacket that never goes out of style."),
    Product(id: '7', name: "Laptop Backpack", price: 55.00, imageUrl: "https://picsum.photos/id/145/200/300", category: "Accessories", description: "A durable and spacious backpack for your laptop and other essentials."),
    Product(id: '8', name: "Coffee Maker", price: 95.00, imageUrl: "https://picsum.photos/id/225/200/300", category: "Home Goods", description: "Brew the perfect cup of coffee every morning."),
  ];
  return allProducts.firstWhere((p) => p.id == id);
}
