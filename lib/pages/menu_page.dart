import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class MenuPage extends StatelessWidget {
  final Color coffeeBrown;
  final Color cream;
  final Color accent;

  const MenuPage({
    super.key,
    required this.coffeeBrown,
    required this.cream,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const Text('Menu', style: TextStyle(fontSize: 22)),
        const SizedBox(height: 12),
        _menuItemWithImage('Espresso', 'Strong and bold', 20, 'https://images.unsplash.com/photo-1520516316563-a04738e98e73'),
        _menuItem('Cappuccino', 'Foamy and smooth', 25),
        _menuItem('Latte', 'Creamy delight', 23),
      ],
    );
  }

  Widget _menuItem(String title, String subtitle, double price) {
    return Card(
      color: coffeeBrown.withOpacity(0.7),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
            backgroundColor: accent,
            child: const Icon(Icons.local_cafe, color: Colors.white)),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Text('\$${price.toStringAsFixed(0)}'),
        onTap: () {},
      ),
    );
  }

  Widget _menuItemWithImage(String title, String subtitle, double price, String imageUrl) {
    return Card(
      color: coffeeBrown.withOpacity(0.7),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        onTap: () {},
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(4)),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: coffeeBrown,
                  highlightColor: coffeeBrown.withOpacity(0.3),
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.white,
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  width: 100,
                  height: 100,
                  color: coffeeBrown,
                  child: Icon(Icons.error, color: cream),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(subtitle),
                    const SizedBox(height: 8),
                    Text(
                      '\$${price.toStringAsFixed(0)}',
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}