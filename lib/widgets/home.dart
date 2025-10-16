import 'package:amazon/home_page.dart';
import 'package:amazon/widgets/cart.dart';
import 'package:amazon/widgets/menu.dart';
import 'package:amazon/widgets/you.dart';
import 'package:flutter/material.dart';
import './bottom_nav_bar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    YouPage(),
    MenuPage(),
    CartPage(),
  ];

  void _onNavTap(int index) {
    setState(() {
      currentIndex = index; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
