import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pages/home_page.dart';
import 'pages/menu_page.dart';
import 'pages/orders_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;

  void _onNavTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );

    final coffeeBrown = const Color(0xFF4E342E);
    final cream = const Color(0xFFFFF8E1);
    final accent = const Color(0xFFD7A86E);

    // pages for bottom navigation
    final pages = <Widget>[
      HomePage(
        coffeeBrown: coffeeBrown,
        cream: cream,
        accent: accent,
      ),
      MenuPage(
        coffeeBrown: coffeeBrown,
        cream: cream,
        accent: accent,
      ),
      OrdersPage(
        coffeeBrown: coffeeBrown,
        cream: cream,
        accent: accent,
      ),
      ProfilePage(
        coffeeBrown: coffeeBrown,
        cream: cream,
        accent: accent,
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: coffeeBrown,
        scaffoldBackgroundColor: coffeeBrown,
        colorScheme: ColorScheme.dark(
          primary: coffeeBrown,
          secondary: accent,
          background: coffeeBrown,
        ),
        useMaterial3: true,
        textTheme: Theme.of(context).textTheme.apply(
              bodyColor: cream,
              displayColor: cream,
            ),
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: coffeeBrown,
          elevation: 2,
          title: Row(
            children: [
              const Icon(Icons.coffee, size: 28),
              const SizedBox(width: 8),
              const Text('Coffee Beans'),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.shopping_bag_outlined),
            ),
          ],
        ),
        drawer: Drawer(
          backgroundColor: coffeeBrown,
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(color: coffeeBrown.withOpacity(0.9)),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: accent,
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Jane Doe', style: TextStyle(fontSize: 18)),
                          SizedBox(height: 4),
                          Text('Member since 2023', style: TextStyle(fontSize: 12)),
                        ],
                      )
                    ],
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: const Text('Home'),
                  onTap: () => _onNavTapped(0),
                ),
                ListTile(
                  leading: const Icon(Icons.menu_book),
                  title: const Text('Menu'),
                  onTap: () => _onNavTapped(1),
                ),
                ListTile(
                  leading: const Icon(Icons.receipt_long),
                  title: const Text('Orders'),
                  onTap: () => _onNavTapped(2),
                ),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Profile'),
                  onTap: () => _onNavTapped(3),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accent,
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.card_giftcard),
                    label: const Text('Rewards'),
                  ),
                )
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: IndexedStack(
            index: _currentIndex,
            children: pages,
          ),
        ),

        bottomNavigationBar: BottomAppBar(
          color: coffeeBrown,
          shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => _onNavTapped(0),
                      icon: Icon(Icons.home, color: _currentIndex == 0 ? accent : cream),
                    ),
                    IconButton(
                      onPressed: () => _onNavTapped(1),
                      icon: Icon(Icons.menu_book, color: _currentIndex == 1 ? accent : cream),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () => _onNavTapped(2),
                      icon: Icon(Icons.receipt_long, color: _currentIndex == 2 ? accent : cream),
                    ),
                    IconButton(
                      onPressed: () => _onNavTapped(3),
                      icon: Icon(Icons.person, color: _currentIndex == 3 ? accent : cream),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}