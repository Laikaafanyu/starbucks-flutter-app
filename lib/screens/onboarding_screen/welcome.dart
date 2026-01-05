import 'package:flutter/material.dart';
import 'welcome2.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFE3F2FD), Color(0xFFFFFFFF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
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

                // Coffee cup with beans (responsive)
                SizedBox(
                  height: screenHeight * 0.35,
                  width: double.infinity,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Cup
                      Image.asset(
                        'assets/images/starbuckcups.png',
                        height: screenHeight * 0.25,
                      ),
                      // Left bean
                      Positioned(
                        left: screenWidth * 0.65,
                        top: screenHeight * 0.05,
                        child: Image.asset(
                          'assets/images/beansl.png',
                          height: screenHeight * 0.10,
                          width: screenHeight * 0.10,
                        ),
                      ),
                      // Right bean
                      Positioned(
                        right: screenWidth * 0.55,
                        top: screenHeight * 0.18,
                        child: Image.asset(
                          'assets/images/beansr.png',
                          height: screenHeight * 0.06,
                          width: screenHeight * 0.20,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Text content
                const Text(
                  'Good Coffee',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF006B3C),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Good Moods',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '“To inspire and nurture the human spirit–one person, one cup and one neighborhood at a time.”',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                    fontStyle: FontStyle.italic,
                  ),
                ),

                const SizedBox(height: 20),

                // Dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircleAvatar(
                      radius: 6,
                      backgroundColor: Color(0xFF00623B),
                    ),
                    SizedBox(width: 10),
                    CircleAvatar(
                      radius: 6,
                      backgroundColor: Colors.grey,
                    ),
                    SizedBox(width: 10),
                    CircleAvatar(
                      radius: 6,
                      backgroundColor: Colors.grey,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Get Started Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const welcome2(),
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

                const SizedBox(height: 16),

                // Log In Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Log In',
                        style: TextStyle(
                          color: Colors.brown[800],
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
      ),
    );
  }
}
