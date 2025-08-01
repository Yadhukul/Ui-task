import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:myntra/Screens/fashion.dart';

class screen_fashion extends StatefulWidget {
  const screen_fashion({super.key});

  @override
  State<screen_fashion> createState() => _screen_fashionState();
}

class _screen_fashionState extends State<screen_fashion> {
  int selectedIndex = 0;
  List<Widget> widgets = [
    Myfashion(),
    Text("2"),
    Text("3"),
    Text("4"),
    Text("5"),
  ];

  List<Map<String, String>> catogeries = [
    {
      'image':
          'asset/sexy-smiling-beautiful-woman-her-handsome-boyfriend-happy-cheerful-family-having-tender-momentsyoung-passionate-couple-hugging-before-having-sex-sensual-pair-getting-closer-kiss-isolated_158538-22597-.png',
      'title': 'Fashion',
    },
    {
      'image': 'asset/photo-1580870069867-74c57ee1bb07-removebg-preview.png',
      'title': 'Beauty'
    },
    {
      'image':
          'asset/gx451Raf_d5182de22211487c923970985218e65b-removebg-preview.png',
      'title': 'Home & Living'
    },
    {
      'image':
          'asset/8-800x800_59e621ec-0aa7-402e-a077-1e3e7269fb19-removebg-preview.png',
      'title': 'Footwear'
    },
    {
      'image':
          'asset/buy-cell-phone-accessories-display-screens-for-lg-l30-mobile-accessories-banner-11562891706dozv7mcvbx-removebg-preview.png',
      'title': 'Accessories'
    }
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 130,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: catogeries.length,
                separatorBuilder: (context, index) => SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = catogeries[index];
                  return Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: (index == selectedIndex)
                                ? Colors.black
                                : Colors.transparent,
                            image: DecorationImage(
                              image: AssetImage(
                                category['image']!,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        category['title']!,
                        style: TextStyle(
                          fontSize: 12,
                          color: (index == selectedIndex)
                              ? Colors.red
                              : Colors.black,
                          fontWeight: index == selectedIndex
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      )
                    ],
                  );
                },
              ),
            ),
            widgets[selectedIndex],
          ],
        ),
      ),
    );
  }
}
