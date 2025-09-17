import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Using Google Fonts for Poppins
    final textTheme = Theme.of(context).textTheme;
    return MaterialApp(
      title: 'DealDash Prototype',
      theme: ThemeData(
        primaryColor: const Color(0xFF0A2463), // Deep Blue
        colorScheme: ColorScheme.fromSwatch()
            .copyWith(secondary: const Color(0xFFFF8A00)), // Vibrant Orange
        textTheme: GoogleFonts.poppinsTextTheme(textTheme).copyWith(
          headlineLarge: GoogleFonts.poppins(
              fontWeight: FontWeight.w700, color: Colors.white),
          bodyLarge: GoogleFonts.poppins(color: Colors.grey[800]),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Image.asset('assets/logo.png', height: 40), // Add your logo asset
        centerTitle: false,
        actions: [
          TextButton(onPressed: () {}, child: const Text('Log In')),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.secondary,
              ),
              child: const Text('Sign Up'),
            ),
          ),
          const Icon(Icons.shopping_cart_outlined),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            HowItWorksSection(),
            FeaturedAuctionsSection(),
            TestimonialsSection(),
            CategoriesSection(),
          ],
        ),
      ),
      // Simple Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.gavel), label: 'Auctions'),
          BottomNavigationBarItem(icon: Icon(Icons.wine_bar), label: 'Winners'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// --- HERO SECTION WIDGET ---
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60.0, horizontal: 20.0),
      decoration: BoxDecoration(
        // Replace with your network image or asset image
        image: DecorationImage(
          image: NetworkImage(
              'https://placehold.co/1200x600/0A2463/FFFFFF/png?text=Live+Auctions'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.5), BlendMode.darken),
        ),
      ),
      child: Column(
        children: [
          Text(
            'WIN AMAZING DEALS FOR PENNIES!',
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            'Join the fun! Bid on brand-name products and save up to 95%.',
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              textStyle: const TextStyle(fontSize: 18),
            ),
            child: const Text('START BIDDING NOW'),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            child: const Text('See How It Works →'),
          ),
        ],
      ),
    );
  }
}

// --- HOW IT WORKS SECTION WIDGET ---
class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 50.0, horizontal: 20.0),
      color: Colors.white,
      child: Column(
        children: [
          Text('How to Win on DealDash',
              style: GoogleFonts.poppins(
                  fontSize: 28, fontWeight: FontWeight.w600)),
          const SizedBox(height: 40),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              HowItWorksStep(
                icon: Icons.person_add,
                title: '1. Sign Up',
                description: 'Create your free account & get free bids to start!',
              ),
              HowItWorksStep(
                icon: Icons.gavel,
                title: '2. Bid Smart',
                description:
                'Place your bids. Every bid extends the timer and raises the price by a penny.',
              ),
              HowItWorksStep(
                icon: Icons.emoji_events,
                title: '3. Win & Save!',
                description:
                'Be the last bidder when the timer hits zero to win the item at a huge discount!',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Reusable Step Widget for HowItWorksSection
class HowItWorksStep extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const HowItWorksStep({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(icon, size: 60, color: Theme.of(context).primaryColor),
            const SizedBox(height: 16),
            Text(title,
                style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(description,
                textAlign: TextAlign.center, style: const TextStyle(height: 1.4)),
          ],
        ),
      ),
    );
  }
}

// --- FEATURED AUCTIONS SECTION WIDGET ---
class FeaturedAuctionsSection extends StatelessWidget {
  const FeaturedAuctionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 50.0),
      color: Colors.grey[100],
      child: Column(
        children: [
          Text('Happening Now - Live Auctions!',
              style: GoogleFonts.poppins(
                  fontSize: 28, fontWeight: FontWeight.w600)),
          const SizedBox(height: 30),
          // Using a Carousel slider for multiple items
          CarouselSlider(
            options: CarouselOptions(
              height: 320.0,
              enlargeCenterPage: true,
              autoPlay: true,
              aspectRatio: 16 / 9,
              autoPlayCurve: Curves.fastOutSlowIn,
              enableInfiniteScroll: true,
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              viewportFraction: 0.8,
            ),
            items: [1, 2, 3, 4, 5].map((i) {
              return AuctionItemCard(itemNumber: i);
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// Reusable Auction Card Widget
class AuctionItemCard extends StatelessWidget {
  final int itemNumber;

  const AuctionItemCard({super.key, required this.itemNumber});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12), topRight: Radius.circular(12)),
            child: Image.network(
              'https://placehold.co/300x200/0A2463/FFFFFF/png?text=Product+$itemNumber',
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Awesome Product #$itemNumber',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                const Text('Retail: ~~\$999.00~~',
                    style: TextStyle(
                        decoration: TextDecoration.lineThrough, color: Colors.grey)),
                Text('Current Bid: \$12.4$itemNumber',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.secondary)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Simulated Live Timer
                    const Row(
                      children: [
                        Icon(Icons.timer, size: 16, color: Colors.red),
                        SizedBox(width: 4),
                        Text('0:1${itemNumber}s',
                            style: TextStyle(color: Colors.red)),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.secondary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('BID NOW'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- TESTIMONIALS SECTION WIDGET ---
class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 50.0, horizontal: 20.0),
      color: Colors.white,
      child: Column(
        children: [
          Text('See What Our Winners Say',
              style: GoogleFonts.poppins(
                  fontSize: 28, fontWeight: FontWeight.w600)),
          const SizedBox(height: 40),
          CarouselSlider(
            options: CarouselOptions(
              height: 180.0,
              autoPlay: true,
              enlargeCenterPage: true,
            ),
            items: [1, 2, 3].map((i) {
              return Container(
                width: MediaQuery.of(context).size.width * 0.8,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(
                              'https://placehold.co/100/0A2463/FFFFFF/png?text=U'),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Sarah K.',
                                  style: TextStyle(fontWeight: FontWeight.bold)),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 16),
                                  Icon(Icons.star, color: Colors.amber, size: 16),
                                  Icon(Icons.star, color: Colors.amber, size: 16),
                                  Icon(Icons.star, color: Colors.amber, size: 16),
                                  Icon(Icons.star, color: Colors.amber, size: 16),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Text(
                      '"I won a \$500 gift card for less than \$30! DealDash is legit!"',
                      style: GoogleFonts.poppins(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Placeholder for trust seal logos - use Image.asset for real images
              // Image.asset('assets/bbb.png', height: 40),
              // SizedBox(width: 20),
              // Image.asset('assets/mcafee.png', height: 40),
            ],
          )
        ],
      ),
    );
  }
}

// --- CATEGORIES SECTION WIDGET ---
class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> categories = [
      {'icon': Icons.smartphone, 'label': 'Electronics'},
      {'icon': Icons.home, 'label': 'Home & Garden'},
      {'icon': Icons.card_giftcard, 'label': 'Gift Cards'},
      {'icon': Icons.diamond, 'label': 'Jewelry'},
      {'icon': Icons.toys, 'label': 'Toys'},
      {'icon': Icons.checkroom, 'label': 'Fashion'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 50.0, horizontal: 20.0),
      color: Colors.grey[100],
      child: Column(
        children: [
          Text('Find Your Favorite Categories',
              style: GoogleFonts.poppins(
                  fontSize: 28, fontWeight: FontWeight.w600)),
          const SizedBox(height: 30),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(), // to disable GridView's scrolling
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // 3 items per row
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.2, // Slightly taller than wide
            ),
            itemCount: categories.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                elevation: 2,
                child: InkWell(
                  onTap: () {
                    // Navigate to category page
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(categories[index]['icon'],
                          size: 30, color: Theme.of(context).primaryColor),
                      const SizedBox(height: 10),
                      Text(categories[index]['label'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}