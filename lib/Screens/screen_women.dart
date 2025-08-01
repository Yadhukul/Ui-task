import 'package:flutter/material.dart';
import 'package:myntra/Screens/screen_top.dart';
import 'package:myntra/Screens/women_model.dart';

class ScreenWomen extends StatefulWidget {
  const ScreenWomen({super.key});

  @override
  State<ScreenWomen> createState() => _ScreenWomenState();
}

class _ScreenWomenState extends State<ScreenWomen> {
  int selectedindex = 0;
  List<Widget> widgetss = const [
    Screen_tops(),
    Text("2"),
    Text("3"),
    Text("4"),
    Text("5"),
  ];
  List<WomenModel> womenimage = [
    WomenModel(
        Image: 'asset/eadf91c510bb4e84b143ea773ee36d55-removebg-preview.png',
        title: 'Tops',
        title1: 'Starting ₹129'),
    WomenModel(
        Image: 'asset/c0721e5dfeba500cb1430b66f0c84921-removebg-preview.png',
        title: 'Dress',
        title1: 'Starting ₹199'),
    WomenModel(
        Image: 'asset/c2247051dfbe26fea23ef2295eb29ba3-removebg-preview.png',
        title: 'Jeans',
        title1: 'Staring ₹399'),
    WomenModel(
        Image: 'asset/4d3264c39240f37969193ad32594c11d-removebg-preview.png',
        title: 'Kuruta',
        title1: 'Staring ₹499'),
    WomenModel(
        Image: 'asset/71d8e12e0bd3a6c6b3baa5abba1c2cd9-removebg-preview.png',
        title: 'Footwear',
        title1: 'Starting ₹249')
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: womenimage.length,
                separatorBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: SizedBox(height: 20),
                ),
                itemBuilder: (context, index) {
                  final items = womenimage[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(children: [
                      const SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            selectedindex = index;
                          });
                        },
                        child: Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 232, 214, 58),
                            borderRadius: BorderRadius.circular(40),
                            // color: (index == selectedindex)
                            //     ? Colors.yellow
                            //     : Colors.transparent,
                            image: DecorationImage(
                                image: AssetImage(items.Image),
                                fit: BoxFit.contain),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        items.title,
                        style: TextStyle(
                          fontSize: 12,
                          color: (index == selectedindex)
                              ? Colors.red
                              : Colors.black,
                          fontWeight: index == selectedindex
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        items.title1,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                          // fontWeight: index == selectedindex
                          //     ? FontWeight.bold
                          //     : FontWeight.normal,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      )
                    ]),
                  );
                },
              ),
            ),
            widgetss[selectedindex]
          ],
        ),
      ),
    );
  }
}
