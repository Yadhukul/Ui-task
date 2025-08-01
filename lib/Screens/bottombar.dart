import 'package:flutter/material.dart';
import 'package:myntra/Screens/Home.dart';
import 'package:myntra/Screens/laxury.dart';
import 'package:myntra/Screens/screen_fwd.dart';
import 'package:myntra/Screens/shoppingBag.dart';

class Mybottom extends StatefulWidget {
  const Mybottom({super.key});

  @override
  State<Mybottom> createState() => _MybottomState();
}

class _MybottomState extends State<Mybottom> {
  List _Screens = [
    ScreenHome(),
    Myfwd(),
    Screen_Luxury(),
    Screen_Shopingbg(),
  ];
  int _Selectedindex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Expanded(child: _Screens[_Selectedindex]),
      BottomNavigationBar(
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedItemColor: Colors.red,
          unselectedItemColor: Colors.black,
          backgroundColor: Colors.white,
          currentIndex: _Selectedindex,
          onTap: (index) {
            setState(() {
              _Selectedindex = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: SizedBox(
                  height: 30,
                  width: 30,
                  child: Image.asset(
                      'asset/725d42fb10fe3fbf5239b86897c55780-removebg-preview.png')),
              label: 'Home',
            ),
            BottomNavigationBarItem(
                icon: SizedBox(
                  height: 24,
                  child: Image.asset(
                      'asset/3a834aa5-ab8d-4921-8c3e-00ef25a29d01.jpeg'),
                ),
                label: 'Under ₹999'),
            BottomNavigationBarItem(
                icon: SizedBox(
                  height: 24,
                  child: Image.network(
                      'https://logopond.com/logos/9d3914073f5ee286f56c534130cfaec6.png'),
                ),
                label: 'Luxury'),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.shopping_bag_outlined,
                color: Colors.black,
              ),
              label: 'Bag',
            )
          ]),
    ]);
  }
}
