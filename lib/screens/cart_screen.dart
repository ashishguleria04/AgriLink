import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_list.dart';


import '../models/cart_item.dart';


class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartList>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        actions: [
          if (cart.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => _showClearCartDialog(context),
            ),
        ],
      ),
      body: cart.items.isEmpty
          ? _buildEmptyCart()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return Dismissible(
                        key: Key(item.product.id),
                        background: Container(color: Colors.red),
                        onDismissed: (_) {
                          cart.removeItem(item.product.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Removed ${item.product.name}'),
                              action: SnackBarAction(
                                label: 'UNDO',
                                onPressed: () => cart.addItem(item.product),
                              ),
                            ),
                          );
                        },
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: AssetImage(item.product.image),
                          ),
                          title: Text(item.product.name),
                          subtitle: Text('₹${item.product.pricePerKg}/kg × ${item.quantity}'),
                          trailing: Text('₹${item.totalPrice.toStringAsFixed(2)}'),
                          onTap: () => _showQuantityDialog(context, item),
                        ),
                      );
                    },
                  ),
                ),
                _buildTotalSection(context, cart),
              ],
            ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.shopping_cart_outlined, size: 64),
          const SizedBox(height: 16),
          Text(
            'Your cart is empty',
          ),
          const SizedBox(height: 8),
          Text(
            'Add some products from the home screen',
          ),
        ],
      ),
    );
  }

  Widget _buildTotalSection(BuildContext context, CartList cart) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Total (${cart.itemCount} items)',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(
            '₹${cart.totalPrice.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  void _showQuantityDialog(BuildContext context, CartItem item) {
    final cart = Provider.of<CartList>(context, listen: false);
    final quantityController = TextEditingController(text: item.quantity.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Update ${item.product.name}'),
        content: TextField(
          controller: quantityController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Quantity'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final newQuantity = int.tryParse(quantityController.text) ?? 1;
              if (newQuantity > 0) {
                cart.updateQuantity(item.product.id, newQuantity);
              }
              Navigator.pop(context);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showClearCartDialog(BuildContext context) {
    final cart = Provider.of<CartList>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Cart'),
        content: const Text('Are you sure you want to remove all items from your cart?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              cart.clearCart();
              Navigator.pop(context);
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}