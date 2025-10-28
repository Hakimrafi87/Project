import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/coffee.dart';

class CoffeeService {
  // Using a mock API for coffee data
  static const String baseUrl = 'https://api.sampleapis.com/coffee';

  Future<List<Coffee>> getHotCoffees() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/hot'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Coffee.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load hot coffees');
      }
    } catch (e) {
      // Return mock data in case of error or during development
      return _getMockCoffees();
    }
  }

  List<Coffee> _getMockCoffees() {
    return [
      Coffee(
        id: '1',
        title: 'Espresso',
        description: 'Strong and pure coffee shot',
        image: 'https://images.unsplash.com/photo-1520516316563-a04738e98e73',
        ingredients: ['Coffee beans', 'Hot water'],
        price: 3.99,
        rating: 4.8,
      ),
      Coffee(
        id: '2',
        title: 'Cappuccino',
        description: 'Espresso with steamed milk foam',
        image: 'https://images.unsplash.com/photo-1534778101976-62847782c213',
        ingredients: ['Espresso', 'Steamed milk', 'Milk foam'],
        price: 4.99,
        rating: 4.9,
      ),
      Coffee(
        id: '3',
        title: 'Latte',
        description: 'Espresso with steamed milk',
        image: 'https://images.unsplash.com/photo-1561047029-3000c68339ca',
        ingredients: ['Espresso', 'Steamed milk', 'Milk foam'],
        price: 4.50,
        rating: 4.7,
      ),
      // Add more mock coffees as needed
    ];
  }
}