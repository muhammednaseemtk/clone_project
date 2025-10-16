import 'package:amazon/main_appbar.dart';
import 'package:amazon/widgets/menu_items.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import './widgets/circle_photo.dart';
import './widgets/bottom_nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   
    int _currentIndex = 0;
  final List<String> banners = [
    'asset/image/amazon1.jpg',
    'asset/image/amazon2.jpg',
    'asset/image/amazon3.jpg',
    'asset/image/amazon4.jpg',
    'asset/image/amazon5.jpg',
    'asset/image/amazon6.jpg',
    'asset/image/amazon7.jpg',
    'asset/image/amazon8.jpg',
  ];

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      //AppBar
      appBar: AppbarDemo(),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 1),
        
            //first
            CarouselSlider(
              items: banners.map((imagePath) {
                return Builder(
                  builder: (BuildContext context) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 1,
                            offset: Offset(2,2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                          child: Image.asset(
                            imagePath,
                            fit: BoxFit.cover,
                            width: 500,
                          ),
                        ),
                    );
                  },
                );
              }).toList(),
              options: CarouselOptions(
                autoPlay: true,
                enlargeCenterPage: false,
                aspectRatio: 6 / 3,
                autoPlayInterval: const Duration(seconds: 3),
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
            ),
        
            //Second
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: const [
                  Menuitems(text: 'Best festival deals',text1: 'Under ₹499',image: 'asset/image/amazon9.jpg'),
                  Menuitems(text: 'Deals on All in',text1: 'one PCs', image: 'asset/image/amazon10.jpg'),
                  Menuitems(text: 'Deals under ₹599',text1: 'Cashews', image: 'asset/image/amazon11.jpg'),
                  Menuitems(text: 'Deals under ₹299',text1: 'Home & furniture', image: 'asset/image/amazon12.jpg'),
                  Menuitems(text: 'Deals under ₹599',text1: 'Bestselling shoes', image: 'asset/image/amazon13.jpg'),
                  Menuitems(text: 'Deals on Headphones',text1: 'Starting ₹999', image: 'asset/image/amazon14.jpg'),
                  Menuitems(text: 'Everything ',text1: 'Under ₹99', image: 'asset/image/amazon15.jpg')
                ],
              ),
            ),
        
            //Third
            Container(
              child: Column(
                children: [
                  Image.asset('asset/image/amazon16.jpg',
                  fit: BoxFit.fill,
                  height: 250,
                  width: double.infinity,
                  ),
         
                  //Fourth
                  const SizedBox(height: 2,),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: CirclePhoto(items: [
                    {'text': 'Live now', 'image': 'asset/image/amazonLIve.png'},
                    {'text': 'Shop Live', 'image': 'asset/image/shop live.png'},
                    {'text': 'Prime', 'image': 'asset/image/travels.jpg'},
                    {'text': 'Mobiles', 'image': 'asset/image/mobile.jpg'},
                    {'text': 'Fashion', 'image': 'asset/image/fashion.jpg'},
                    {'text': 'PC', 'image': 'asset/image/pc.jpg'},
                    {'text': 'Gym', 'image': 'asset/image/gym.jpg'},
                    {'text': 'Home', 'image': 'asset/image/home.jpg'},
                    {'text': 'Toys', 'image': 'asset/image/toys.jpg'},
                    {'text': 'Sports', 'image': 'asset/image/sports.jpg'},
                    {'text': 'Books', 'image': 'asset/image/books.jpg'},
                    {'text': 'Cycle', 'image': 'asset/image/cycle.jpg'},
                    {'text': 'Beauty', 'image': 'asset/image/beauty.jpg'},
                    {'text': 'Daily Needs', 'image': 'asset/image/dailyneeds.jpg'},
                    {'text': 'Travel', 'image': 'asset/image/travels.jpg'},
                    {'text': 'Alexa', 'image': 'asset/image/alexa.jpg'}
                  ]),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
