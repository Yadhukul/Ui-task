import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:myntra/Screens/bottombar.dart';
import 'package:myntra/Screens/screen_fashion.dart';

class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

class _ScreenHomeState extends State<ScreenHome> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 5,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(130),
            child: AppBar(
              backgroundColor: const Color.fromARGB(255, 214, 172, 159),
              elevation: 0,
              automaticallyImplyLeading: false,
              flexibleSpace: SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on, color: Colors.black),
                          SizedBox(width: 5),
                          Text(
                            'Delivery to',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              '1st Floor - HiLITE Business Park,',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_down, color: Colors.black),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            width: 230,
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Row(
                              children: [
                                Image.network(
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKkUlPHZzeHYDzZ2Nn8--PBGJlF7ZS_dl0xn_lPFyZ7QuCPcvGCnzFg1bScm5_unul1l8&usqp=CAU',
                                  height: 20,
                                  width: 20,
                                ),
                                const SizedBox(width: 5),
                                const Text(
                                  'Search',
                                  style: TextStyle(color: Colors.grey),
                                ),
                                const Spacer(),
                                const Icon(Icons.search, color: Colors.grey),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(IconlyLight.notification),
                          const SizedBox(width: 10),
                          const Icon(Icons.favorite_border),
                          const SizedBox(width: 10),
                          const Icon(Icons.account_circle_outlined),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              bottom: const TabBar(
                isScrollable: false,
                unselectedLabelColor: Colors.black,
                labelColor: Colors.red,
                indicatorColor: Colors.red,
                tabs: [
                  Tab(text: 'All'),
                  Tab(text: 'Men'),
                  Tab(text: 'Women'),
                  Tab(text: 'Kids'),
                  Tab(icon: Icon(Icons.grid_view)),
                ],
              ),
            ),
          ),
          body: const TabBarView(
            physics: NeverScrollableScrollPhysics(),
            children: [
              screen_fashion(),
              Center(child: Text('Men')),
              Center(child: Text('Women')),
              Center(child: Text('Kids')),
              Center(child: Text('Grid View')),
            ],
          ),
        ));
  }
}
