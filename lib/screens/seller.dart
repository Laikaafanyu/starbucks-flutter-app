import 'package:flutter/material.dart';
import 'order.dart';
import 'Home.dart';

class BestSellerScreen extends StatelessWidget {
  const BestSellerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// BOTTOM NAVIGATION (like Home page)
      // bottomNavigationBar: Container(
      //   padding: const EdgeInsets.symmetric(vertical: 14),
      //   decoration: BoxDecoration(
      //     color: Colors.white,
      //     borderRadius: BorderRadius.circular(30),
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.black.withOpacity(0.05),
      //         blurRadius: 10,
      //       ),
      //     ],
      //   ),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //     children: [
      //       // Home Icon -> Home page
      //       GestureDetector(
      //         onTap: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (_) => const Home()),
      //         ),
      //         child: const Icon(Icons.home_outlined),
      //       ),
      //       // Wallet Icon (visual only)
      //       const Icon(
      //         Icons.account_balance_wallet,
      //         color: Color(0xFF00623B),
      //       ),
      //       // Shopping Cart -> Best Seller
      //       GestureDetector(
      //         onTap: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (_) => const BestSellerScreen()),
      //         ),
      //         child: const Icon(Icons.shopping_cart_outlined),
      //       ),
      //       // Order Icon -> Order page
      //       GestureDetector(
      //         onTap: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (_) => const Order()),
      //         ),
      //         child: const Icon(Icons.confirmation_num_outlined),
      //       ),
      //       // Location Icon (visual only)
      //       const Icon(Icons.location_on_outlined),
      //     ],
      //   ),
      // ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 12),

              /// Header
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Image.asset('assets/images/icon.png', height: 40),
                  const Spacer(flex: 2),
                ],
              ),

              const SizedBox(height: 8),
              const Text(
                'Best Seller',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              /// Filters Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.tune),
                  _filterText('FEATURES'),
                  const Icon(Icons.keyboard_arrow_down, size: 18),
                  _filterText('VARIETY'),
                  const Icon(Icons.keyboard_arrow_down, size: 18),
                  _filterText('SIZE'),
                  const Icon(Icons.keyboard_arrow_down, size: 18),
                  const Icon(Icons.filter_alt_outlined),
                ],
              ),

              const SizedBox(height: 24),

              /// Products Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.72,
                  children: const [
                    _ProductCard(
                      image: 'assets/images/caramel.png',
                      title: 'Caramel\nFrappuccino',
                    ),
                    _ProductCard(
                      image: 'assets/images/mocha.png',
                      title: 'Mocha\nFrappuccino',
                    ),
                    _ProductCard(
                      image: 'assets/images/happy.png',
                      title: 'Happy Mondays',
                      showPlay: true,
                    ),
                    _ProductCard(
                      image: 'assets/images/cinnamon.png',
                      title: 'Cinnamon Dolce\nLatte',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _filterText(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF00623B),
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final bool showPlay;

  const _ProductCard({
    required this.image,
    required this.title,
    this.showPlay = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              if (showPlay)
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
