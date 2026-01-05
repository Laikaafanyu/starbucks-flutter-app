import 'package:flutter/material.dart';
import 'package:starbucks/screens/onboarding_screen/welcome3.dart';

class welcome2 extends StatelessWidget {
  const welcome2({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// App Logo
              Image.asset(
                'assets/images/icon.png',
                height: 60,
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: size.height * 0.35,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Image.asset(
                            'assets/images/greencup.png',
                            height: 240,
                          ),

                          Positioned(
                            bottom: 40,
                            left: 40,
                            child: Image.asset(
                              'assets/images/leaves.png',
                              height: 35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Image.asset(
                            'assets/images/pinkcup.png',
                            height: 233,
                          ),
                          Positioned(
                            bottom: 10,
                            right: 40,
                            child: Image.asset(
                              'assets/images/ice.png',
                              height: 60,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// TITLE
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'Starbucks ',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00623B),
                      ),
                    ),
                    TextSpan(
                      text: 'Frappuccino\n',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    TextSpan(
                      text: 'Work can wait',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// SUBTITLE
              Text(
                '“Bring a friend and enjoy a Frappuccino.\nFind stores in your area.”',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CircleAvatar(radius: 6, backgroundColor: Colors.grey),
                  SizedBox(width: 10),
                  CircleAvatar(
                    radius: 6,
                    backgroundColor: Color(0xFF00623B),
                  ),
                  SizedBox(width: 10),
                  CircleAvatar(radius: 6, backgroundColor: Colors.grey),
                ],
              ),

              const Spacer(),

              // GET STARTED BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const welcome3(),
                        ),
                    );

                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    backgroundColor: const Color(0xFF00623B),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// LOGIN
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  GestureDetector(
                    onTap: () {
                      // TODO: Navigate to Login
                    },
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                        color: Color(0xFF00623B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
