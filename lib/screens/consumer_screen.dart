import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/product_card.dart';
import '../models/product_list.dart';
import 'product_detail_screen.dart';
import 'package:farm_direct/screens/cart_screen.dart';
import '../models/cart_list.dart';


class ConsumerScreen extends StatelessWidget {
  const ConsumerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = Provider.of<ProductList>(context).products;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: products.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.info_outline, size: 50),
                  Text('No products available yet!'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (ctx, index) => ProductCard(
                product: products[index],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(
                      product: products[index],
                    ),
                  ),
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CartScreen()),
          );
        },
        child: Consumer<CartList>(
          builder: (context, cart, child) => Badge(
            label: Text(cart.items.length.toString()),
            child: const Icon(Icons.shopping_cart),
          ),
        ),
      ),
    );
  }
}