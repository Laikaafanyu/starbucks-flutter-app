import 'package:flutter/material.dart';
import 'package:starbucks/screens/home.dart';
import 'package:starbucks/screens/mainlayout.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  int currentIndex = 0;
  List<Map<String, dynamic>> pages = [
    {
      "image": "assets/images/starbuckcups.png",
      "body": "Loreh gsdhj shgsfdˆ¨sdh kjhsdg",
      "title": "Good Cofee",
    },

    {
      "image": "assets/images/pinkstarcup.png",
      "body": "Loreh gsdhj shgsfd¨sdh kjhsdg",
      "title": "Sad Cofee",
    },

    {
      "image": "assets/images/pinkcup.png",
      "body": "Loreh gsdhj shgsfdˆ¨sdh kjhsdg",
      "title": "Bad Cofee",
    },
  ];

  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: currentIndex);
  }

  PageController? controller;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Top Icon
              Center(
                child: Image.asset(
                  'assets/images/icon.png',
                  height: screenHeight * 0.1,
                  width: screenHeight * 0.1,
                ),
              ),

              const SizedBox(height: 20),

              // Expanded covers the remainingn space in flexbox
              Expanded(
                child: PageView.builder(
                  itemCount: pages.length,
                  controller: controller,
                  onPageChanged: (value) {
                    setState(() {
                      currentIndex = value;
                    });
                  },
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Container(
                    decoration: BoxDecoration(color: Colors.blue),
                    child: Column(
                      children: [
                        Image.asset(pages[index]['image'], height: 233),
                        Text(pages[index]['title']),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () => setState(() {
                      controller?.jumpToPage(0);
                    }),
                    child: CircleAvatar(
                      radius: 6,
                      backgroundColor: currentIndex == 0
                          ? Color(0xFF00623B)
                          : Colors.grey,
                    ),
                  ),
                  SizedBox(width: 10),
                  InkWell(
                    onTap: () => setState(() {
                      // currentIndex = 0;
                      controller?.jumpToPage(1);
                    }),
                    child: CircleAvatar(
                      radius: 6,
                      backgroundColor: currentIndex == 1
                          ? Color(0xFF00623B)
                          : Colors.grey,
                    ),
                  ),
                  SizedBox(width: 10),
                  InkWell(
                    onTap: () => setState(() {
                      controller?.jumpToPage(2);
                    }),
                    child: CircleAvatar(
                      radius: 6,
                      backgroundColor: currentIndex == 2
                          ? Color(0xFF00623B)
                          : Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainLayout(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: const Color(0xFF00623B),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
