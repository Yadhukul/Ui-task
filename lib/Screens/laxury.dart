// import 'dart:nativewrappers/_internal/vm/lib/core_patch.dart';

// import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class Screen_Luxury extends StatefulWidget {
  const Screen_Luxury({super.key});

  @override
  State<Screen_Luxury> createState() => _Screen_LuxuryState();
}

class _Screen_LuxuryState extends State<Screen_Luxury> {
  TextEditingController seraching = TextEditingController();
  int values = 0;
  int result = 0;
  void Addvale() {
    setState(() {
      int input = int.tryParse(seraching.text) ?? 0;
      result += input;
      seraching.clear();
      result += input;
      Text(
        'Result: $result',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(hintText: 'calculate...'),
              keyboardType: TextInputType.name,
              // onChanged: (value) {
              //   setState(() {
              //     values = value;
              //   });
              //   print(values);
              // },
              controller: seraching,
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                ElevatedButton(
                    onPressed: () {
                      setState(() {
                        seraching.clear();
                      });
                    },
                    child: Icon(Icons.add)),
                ElevatedButton(onPressed: () {}, child: Icon(Icons.remove)),
                ElevatedButton(onPressed: () {}, child: Text('%')),
                ElevatedButton(onPressed: () {}, child: Text('X')),
              ],
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(90),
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
                ))));
  }
}
