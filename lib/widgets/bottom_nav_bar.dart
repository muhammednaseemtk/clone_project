  import 'package:flutter/material.dart';

  class BottomNavBar extends StatelessWidget {
    final int currentIndex;
    final ValueChanged<int> onTap;
    const BottomNavBar({super.key,required this.currentIndex,required this.onTap});

    @override
    Widget build(BuildContext context) {
      return BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: currentIndex,
        selectedItemColor: Colors.orangeAccent,
        showUnselectedLabels: true,
        unselectedItemColor: Colors.black,
        onTap: onTap,
        items: const[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home'
            
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_outlined),
            label: 'You'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: 'Menu'
          ),
        ]
        );
    }
  }