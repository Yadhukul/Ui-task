import 'package:flutter/material.dart';

class Screen_Shopingbg extends StatefulWidget {
  const Screen_Shopingbg({super.key});

  @override
  State<Screen_Shopingbg> createState() => _Screen_ShopingbgState();
}

class _Screen_ShopingbgState extends State<Screen_Shopingbg> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'SHOPPING BAG',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.favorite_border))
        ],
      ),
    );
  }
}
