import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  final Color coffeeBrown;
  final Color cream;
  final Color accent;

  const OrdersPage({
    super.key,
    required this.coffeeBrown,
    required this.cream,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Orders', style: TextStyle(fontSize: 22)),
          SizedBox(height: 12),
          Text('No recent orders.'),
        ],
      ),
    );
  }
}