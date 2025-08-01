import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:myntra/Screens/fashion_model.dart';

class Myfashion extends StatefulWidget {
  const Myfashion({super.key});

  @override
  State<Myfashion> createState() => _MyfashionState();
}

class _MyfashionState extends State<Myfashion> {
  List<CategoryModel> category = [
    CategoryModel(
        title: '>',
        image: 'asset/f869f0b2dd2ab59a33d10c8f97856251-removebg-preview.png'),
    CategoryModel(
        title: '₹999 >',
        image: 'asset/c0721e5dfeba500cb1430b66f0c84921-removebg-preview.png'),
    CategoryModel(
        title: '₹800 >',
        image: 'asset/1a8da5085d7eafddc1117a05795221d2-removebg-preview.png'),
    CategoryModel(
        title: '₹999 >',
        image: 'asset/b47ebb148e8b1ff5b1dc1dedd8b77ed6-removebg-preview.png')
  ];
  List<FashionModel> fashion = [
    FashionModel(
        title: 'Raki\ngifting',
        imageUrl:
            'asset/ee2291358e0bf8e2a1ba0c6179eeffe4-removebg-preview.png'),
    FashionModel(
        title: 'Shirts >',
        imageUrl:
            'asset/7d03b1e6ea5dd2d2307d5ca486d32b35-removebg-preview.png'),
    FashionModel(
        title: 'Jeans >',
        imageUrl:
            'asset/7d9d37b96d56728b2766058a850dd97e-removebg-preview.png'),
    FashionModel(
        title: 'Casual Shoes >',
        imageUrl:
            'asset/8-800x800_59e621ec-0aa7-402e-a077-1e3e7269fb19-removebg-preview.png'),
    FashionModel(
        title: 'Sports Shoes',
        imageUrl:
            'asset/6402dd5bdcbee834795d6883da9c79a1-removebg-preview.png'),
    FashionModel(
        title: 'Tshirts >',
        imageUrl:
            'asset/580ed5f3a5c864a94fac332e8f7566ab-removebg-preview.png'),
    FashionModel(
        title: 'Trousers >',
        imageUrl:
            'asset/5cec66d4929d79af16ebce6c5958a615-removebg-preview.png'),
    FashionModel(
        title: 'Headphone >',
        imageUrl: 'asset/1f462c92ed7af45b6f891c9f15419805-removebg-preview.png')
  ];
  List<String> scrolImage = [
    'https://i.pinimg.com/736x/05/bc/c7/05bcc7deceeaeed683f7d840a2f1d146.jpg',
    'https://i.pinimg.com/1200x/e2/02/cc/e202cc42f69f6b2512d2d24f3dd93aed.jpg',
    'https://i.pinimg.com/736x/b5/e8/f4/b5e8f40f058cd41615d062827cf768ee.jpg',
    'https://i.pinimg.com/1200x/62/16/63/621663a5d6f808fb19af5e4f5349a45d.jpg',
    'https://i.pinimg.com/1200x/c9/4b/80/c94b80778cc44b28a45fe4aea8415e52.jpg',
    'https://i.pinimg.com/1200x/75/1d/2b/751d2b30f041d6a7ec336dbdef797311.jpg',
    'https://i.pinimg.com/1200x/09/cf/ce/09cfcefb17bd597e4f2f88ed750b5f06.jpg',
    'https://i.pinimg.com/1200x/22/05/06/220506e55b35f626c9bc28f42e3609df.jpg',
    'https://i.pinimg.com/736x/b0/c5/38/b0c5382dd3d869949534faac1b169558.jpg',
    'https://i.pinimg.com/1200x/07/69/9b/07699b721f7ba94e1e32ab8e87c48476.jpg'
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 50,
          width: 500,
          child: Image.asset('asset/offer.jpeg'),
        ),
        const SizedBox(
          height: 30,
        ),
        FlutterCarousel(
            options: FlutterCarouselOptions(
                height: 150,
                autoPlay: true,
                enlargeCenterPage: true,
                showIndicator: true,
                slideIndicator: CircularSlideIndicator()),
            items: scrolImage.map((url) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  url,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              );
            }).toList()),
        const SizedBox(
          height: 30,
        ),
        const SizedBox(
          height: 30,
          width: 500,
          child: Text(
            'Countinue Browsing These Brands',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey),
              ),
              height: 250,
              width: 160,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    child: Image.network(
                      'https://i.pinimg.com/736x/93/4e/fe/934efe99ede673a489b43afcfc8b91eb.jpg',
                      height: 200,
                      width: double.infinity,
                      // fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Dove',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: fashion.length,
            itemBuilder: (context, index) {
              final item = fashion[index];
              return Container(
                height: 50,
                width: index == 0 ? 150 : 100,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(item.imageUrl),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        item.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: fashion.length,
            itemBuilder: (context, index) {
              final item = fashion[index];
              return Container(
                height: 50,
                width: index == 0 ? 150 : 100,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(item.imageUrl),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        item.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        const Row(
          children: [
            Text(
              'Hi there',
              style: TextStyle(fontWeight: FontWeight.bold),
            )
          ],
        ),
        const Row(
          children: [Text('Still looking for this?')],
        ),
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey),
              ),
              height: 250,
              width: 160,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    child: Image.network(
                      'https://i.pinimg.com/736x/93/4e/fe/934efe99ede673a489b43afcfc8b91eb.jpg',
                      height: 200,
                      width: double.infinity,
                      // fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Shampoo',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            separatorBuilder: (context, index) => const SizedBox(
              width: 12,
            ),
            itemCount: category.length,
            itemBuilder: (context, index) {
              final items = category[index];
              return Container(
                height: 120,
                width: 100,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          items.image,
                          width: 100,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      items.title,
                      // textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 12),
                    ),
                    const SizedBox(
                      height: 20,
                    )
                  ],
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
