import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';

class Screen_tops extends StatefulWidget {
  const Screen_tops({super.key});

  @override
  State<Screen_tops> createState() => _Screen_topsState();
}

class _Screen_topsState extends State<Screen_tops> {
  List<String> images_topscreen = [
    'https://i.pinimg.com/originals/fc/b4/17/fcb417e5e35a1c7a99fec15e10e4546e.gif',
    'https://i.pinimg.com/736x/3c/f5/d0/3cf5d0230d1f39e2c0e02b18565b0ed8.jpg',
    'https://i.pinimg.com/736x/7d/c8/cf/7dc8cf1e4a04270c39f29b40bcc23f6c.jpg',
    'https://i.pinimg.com/1200x/c1/95/a1/c195a13ba15365fa2219877887282df4.jpg',
    'https://i.pinimg.com/1200x/ff/77/bb/ff77bb54104159804f94781b5da0e762.jpg',
    'https://i.pinimg.com/736x/ce/53/f0/ce53f034c14ec2f776218a49556a0f27.jpg',
    'https://i.pinimg.com/736x/65/a1/b2/65a1b26667a91cacf4ce59e3c9c2dbb1.jpg',
    'https://i.pinimg.com/736x/30/10/b9/3010b993baaac035eb2e987f0d62621d.jpg',
    'https://i.pinimg.com/1200x/89/38/02/8938023b833219ce162e3261aa647d75.jpg',
    'https://i.pinimg.com/736x/9c/f5/be/9cf5bebd2f46c7ab0f701964b87a6684.jpg',
    'https://i.pinimg.com/736x/d9/8f/b5/d98fb58ec8cadd731cff18dbf41b121a.jpg',
    'https://i.pinimg.com/736x/d2/9e/64/d29e64cbc868eb7a124b83753cf11acb.jpg',
    'https://i.pinimg.com/736x/d4/00/bf/d400bf6f5587ea7fef1eb00c10e31e84.jpg'
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(
          height: 100,
          width: 600,
          child: Image(
            fit: BoxFit.cover,
            image: AssetImage(
              'asset/c34918b1-142c-4945-8773-42f0a7f18d34.jpeg',
            ),
            height: 40,
            width: 500,
            // color: Colors.amberAccent,
          ),
        ),
        const SizedBox(
          height: 5,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: FlutterCarousel(
              options: FlutterCarouselOptions(
                  height: 350,
                  autoPlay: true,
                  viewportFraction: 1.0,
                  enlargeCenterPage: true,
                  showIndicator: true,
                  slideIndicator: CircularSlideIndicator()),
              items: images_topscreen.map((url) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    url,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList()),
        ),
        SizedBox(
          height: 20,
        ),
        Container(
          height: 100,
          width: 300,
          child: Image.asset('asset\b2134098-dd9a-4c2e-b841-879f9d44f5e3.jpeg'),
        )
      ],
    );
  }
}
