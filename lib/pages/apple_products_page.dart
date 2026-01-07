import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/cart_model.dart';
import 'product_detail_page.dart';
import 'cart_page.dart';

class AppleProductsPage extends StatelessWidget {
  const AppleProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final apples = [
      Product(
        id: 'apple1',
        name: 'Red Apple',
        price: 2.5,
        image: 'assets/169673247_l-scaled.webp',
        unit: '1 kg',
        description: 'Fresh and juicy red apples, directly from the farm.',
      ),
      Product(
        id: 'apple2',
        name: 'Green Apple',
        price: 3.0,
        image: 'assets/apple_158989157.jpg',
        unit: '1 kg',
        description: 'Crisp green apples with a refreshing sour taste.',
      ),
      Product(
        id: 'apple3',
        name: 'Golden Apple',
        price: 2.8,
        image: 'assets/apple.webp',
        unit: '1 kg',
        description: 'Sweet golden apples rich in flavor and nutrients.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Apples'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              '32 items',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: apples.length,
              itemBuilder: (context, index) {
                final product = apples[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🍎 IMAGE (ICON REMOVED)
                        Expanded(
                          child: Center(
                            child: Image.asset(
                              product.image,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product.unit,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '\$${product.price}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // 🟢 ADD TO CART
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<CartModel>().addItem(
                                    CartItem(
                                      id: product.id,
                                      name: product.name,
                                      image: product.image,
                                      price: product.price,
                                    ),
                                  );

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                      '${product.name} added to cart'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('Add to Cart'),
                          ),
                        ),

                        const SizedBox(height: 6),

                        // 🟠 BUY NOW → CHECKOUT POPUP
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              final user =
                                  FirebaseAuth.instance.currentUser;

                              if (user == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please login first'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              final cart =
                                  context.read<CartModel>();

                              cart.clearCart();

                              cart.addItem(
                                CartItem(
                                  id: product.id,
                                  name: product.name,
                                  image: product.image,
                                  price: product.price,
                                ),
                              );

                              showCheckoutDialog(context, cart);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('Buy Now'),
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
