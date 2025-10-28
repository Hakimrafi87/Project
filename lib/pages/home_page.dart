import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../models/coffee.dart';
import '../services/coffee_service.dart';

class HomePage extends StatefulWidget {
  final Color coffeeBrown;
  final Color cream;
  final Color accent;

  const HomePage({
    super.key,
    required this.coffeeBrown,
    required this.cream,
    required this.accent,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CoffeeService _coffeeService = CoffeeService();
  List<Coffee> _coffees = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCoffees();
  }

  Future<void> _loadCoffees() async {
    try {
      final coffees = await _coffeeService.getHotCoffees();
      setState(() {
        _coffees = coffees;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Widget _buildFeaturedCoffeeCard(Coffee coffee) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: CachedNetworkImageProvider(coffee.image),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3),
            BlendMode.darken,
          ),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              widget.coffeeBrown.withOpacity(0.8),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              coffee.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.star, color: widget.accent, size: 20),
                const SizedBox(width: 4),
                Text(
                  coffee.rating.toString(),
                  style: TextStyle(color: widget.cream),
                ),
                const SizedBox(width: 16),
                Text(
                  '\$${coffee.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: widget.cream,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoffeeGridItem(Coffee coffee) {
    return Card(
      color: widget.coffeeBrown.withOpacity(0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(4),
              ),
              child: CachedNetworkImage(
                imageUrl: coffee.image,
                fit: BoxFit.cover,
                width: double.infinity,
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: widget.coffeeBrown,
                  highlightColor: widget.coffeeBrown.withOpacity(0.3),
                  child: Container(
                    color: Colors.white,
                  ),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  coffee.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: widget.cream,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${coffee.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: widget.accent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          // Featured Coffees Carousel
          if (_coffees.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 24, bottom: 8),
              child: Text(
                'Featured Coffees',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: widget.cream,
                ),
              ),
            ),
            CarouselSlider.builder(
              itemCount: _coffees.length,
              options: CarouselOptions(
                height: 200,
                viewportFraction: 0.85,
                enableInfiniteScroll: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                enlargeCenterPage: true,
              ),
              itemBuilder: (context, index, realIndex) {
                return _buildFeaturedCoffeeCard(_coffees[index]);
              },
            ),
          ],

          // Coffee Grid
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Our Menu',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: widget.cream,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'See All',
                        style: TextStyle(color: widget.accent),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_isLoading)
                  Center(
                    child: CircularProgressIndicator(
                      color: widget.accent,
                    ),
                  )
                else if (_coffees.isEmpty)
                  Center(
                    child: Column(
                      children: [
                        Icon(Icons.coffee, size: 48, color: widget.cream),
                        const SizedBox(height: 16),
                        Text(
                          'No coffees available',
                          style: TextStyle(color: widget.cream),
                        ),
                      ],
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: _coffees.length.clamp(0, 4),
                    itemBuilder: (context, index) {
                      return _buildCoffeeGridItem(_coffees[index]);
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}