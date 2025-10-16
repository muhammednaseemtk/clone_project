import 'package:amazon/main_appbar.dart';
import 'package:amazon/widgets/orders.dart';
import 'package:amazon/widgets/you_first.dart';
import 'package:amazon/widgets/you_second.dart';
import 'package:amazon/widgets/you_third.dart';
import 'package:flutter/material.dart';

class YouPage extends StatefulWidget {
  const YouPage({super.key});

  @override
  State<YouPage> createState() => _YouPageState();
}

class _YouPageState extends State<YouPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarDemo(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              //Left side
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.blueGrey[200],
                    radius: 18,
                    child: Icon(Icons.person_outline, color: Colors.white),
                  ),
                ),
                Text('Hello, Naseem'),
                Icon(Icons.keyboard_arrow_down_outlined),

                //Right side
                Spacer(),
                Icon(Icons.settings_outlined),
                SizedBox(width: 15),
                Icon(Icons.notifications_none),
                SizedBox(width: 15),
                Image.asset('asset/image/indianflag.png', height: 15),
                SizedBox(width: 7),
                Text('EN'),
                SizedBox(width: 12),
              ],
            ),

            //First
            Padding(
              padding: const EdgeInsets.all(2.0),
             child: Row(
                  children: [
                    SizedBox(width: 5,),
                    YouFirst(
                      text: 'Orders',
                      ontap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => OrdersPage()),
                        );
                      },
                    ),
                    SizedBox(width: 5),
                    YouFirst(text: 'Buy again'),
                    SizedBox(width: 5),
                    YouFirst(text: 'Account'),
                    SizedBox(width: 5),
                    YouFirst(text: 'Lists'),
                  ],
                ),
            ),

            //Second
            YouSecond(
              text: 'Your Orders',
              text1: 'Hi! You have no recent orders.',
              text2: 'Return to the Homepage',
            ),
            Divider(thickness: 4, color: Colors.grey[400]),
            YouSecond(
              text: 'Buy Again',
              text1: 'See what others are reordering on Buy Again',
              text2: 'Visit Buy Again',
            ),
            Divider(thickness: 12, color: Colors.grey[400]),
            YouSecond(
              text: 'Your Lists',
              text1: 'You haven`t created any lists',
              text2: 'Create a List',
            ),
            Divider(thickness: 4, color: Colors.grey[400]),

            //Third
            Container(
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Account',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Text(
                    'See all',
                    style: TextStyle(fontSize: 18, color: Colors.cyan),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(width: 7),
                  YouThird(text: 'You Orders'),
                  SizedBox(width: 7),
                  YouThird(text: 'Your Addresses'),
                  SizedBox(width: 7),
                  YouThird(text: 'Amazon Pay UPI'),
                  SizedBox(width: 7),
                  YouThird(text: 'Subscribe & Save'),
                  SizedBox(width: 7),
                  YouThird(text: 'View Amazon Pay balanc statement'),
                  SizedBox(width: 7),
                  YouThird(text: 'MemberShips & Subscriptions'),
                ],
              ),
            ),
            
            //Fourth
            SizedBox(height: 5),
            Divider(thickness: 4, color: Colors.grey[400]),
            Container(
              alignment: Alignment.topRight,
              padding: EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Rewards',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'See all',
                    style: TextStyle(color: Colors.cyan, fontSize: 18),
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
            Container(
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Cashback earned', style: TextStyle(fontSize: 12)),
                        Text('Collected offers', style: TextStyle(fontSize: 12)),
                        Text('Scratch cards', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(height: 4,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'asset/image/cashback.png',
                              height: 20,
                              width: 20,
                            ),
                            Text(
                              '0',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Image.asset(
                              'asset/image/collectedoffers.png',
                              height: 20,
                              width: 20,
                            ),
                            Text(
                              '0',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Image.asset(
                              'asset/image/scratchcards.png',
                              height: 30,
                              width: 30,
                            ),
                            Text(
                              '0',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Divider(thickness: 4,color: Colors.grey[400]),

            //Fifth
            Container(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child:Column(
                  children: [
                    Row(
                      children: [
                        Text('Need more help?',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
                      ],
                    ),
                    SizedBox(height: 2,),
                    YouThird(text: 'Visit customer service'),
                  ],
                )
              ),
            ),
            Divider(thickness: 4,color: Colors.grey[400])
          ],
        ),
      ),
    );
  }
}
