// pages/category_page.dart
import 'package:flutter/material.dart';
import 'apple_products_page.dart';


class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'Vegetables', 'icon': Icons.eco, 'color': Colors.green, 'count': 45},
      {'name': 'Fruits', 'icon': Icons.apple, 'color': Colors.red, 'count': 32},
      {'name': 'Dairy', 'icon': Icons.local_drink, 'color': Colors.blue, 'count': 28},
      {'name': 'Meat & Fish', 'icon': Icons.restaurant, 'color': Colors.brown, 'count': 24},
      {'name': 'Bakery', 'icon': Icons.bakery_dining, 'color': Colors.amber, 'count': 36},
      {'name': 'Beverages', 'icon': Icons.local_cafe, 'color': Colors.orange, 'count': 52},
      {'name': 'Snacks', 'icon': Icons.cookie, 'color': Colors.purple, 'count': 41},
      {'name': 'Household', 'icon': Icons.home, 'color': Colors.cyan, 'count': 38},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Container(
            decoration: BoxDecoration(
              color: category['color'] as Color,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: (category['color'] as Color).withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
  if (category['name'] == 'Fruits') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AppleProductsPage(),
      ),
    );
  }
},
                borderRadius: BorderRadius.circular(15),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        category['icon'] as IconData,
                        size: 40,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        category['name'] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${category['count']} items',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}