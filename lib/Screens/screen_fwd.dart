import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:myntra/Screens/screen_women.dart';

class Myfwd extends StatefulWidget {
  const Myfwd({super.key});

  @override
  State<Myfwd> createState() => _MyfwdState();
}

class _MyfwdState extends State<Myfwd> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 4,
        child: Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(90),
              child: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                automaticallyImplyLeading: false,
                flexibleSpace: SafeArea(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(),
                        Row(
                          children: [
                            Container(
                              width: 230,
                              height: 40,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    'asset/3a834aa5-ab8d-4921-8c3e-00ef25a29d01.jpeg',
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
                            const SizedBox(width: 20),
                            const Icon(IconlyLight.notification),
                            const SizedBox(width: 20),
                            const Icon(Icons.favorite_border),
                            const SizedBox(width: 20),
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
                    Tab(text: 'Women'),
                    Tab(text: 'Men'),
                    Tab(text: 'Trending'),
                    Tab(icon: Icon(Icons.grid_view)),
                  ],
                ),
              ),
            ),
            body: const TabBarView(
              physics: NeverScrollableScrollPhysics(),
              children: [
                ScreenWomen(),
                Center(child: Text('MEn')),
                Center(child: Text('Tranding')),
                Center(child: Text('Ico'))
              ],
            )));
  }
}
