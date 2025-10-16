import 'package:amazon/home_page.dart';
import 'package:amazon/main_appbar.dart';
import 'package:amazon/widgets/bottom_nav_bar.dart';
import 'package:amazon/widgets/home.dart';
import 'package:amazon/widgets/you.dart';
import 'package:flutter/material.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarDemo(),
    
      
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(top: 10, left: 10),
            child: Row(
              children: [
                Text(
                  'Your Orders',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Divider(color: Colors.grey[400]),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 30,
              child: Row(
                children: [
                  Icon(Icons.search_outlined, color: Colors.cyan),
                  SizedBox(width: 10),
                  Text('Search all Orders'),
                  Spacer(),
                  VerticalDivider(),
                  SizedBox(width: 5),
                  Text('Filter'),
                  SizedBox(width: 5),
                  Icon(Icons.keyboard_arrow_right_outlined),
                ],
              ),
            ),
          ),
          Divider(thickness: 6, color: Colors.grey[400]),

          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Purchase history',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),

          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Past three months',
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
          SizedBox(height: 18),
          Center(
            child: Text(
              'Looks like you haven`t placed an order in the last 3 months',
              style: TextStyle(fontSize: 15),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 50,),
          Text('You have reached the end of Your Orders'),
         
        ],
      ),
    );
  }
}

  