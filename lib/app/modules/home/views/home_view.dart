import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin {
  final orangeColor = const Color(0xFFFF8C00);
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isTablet = constraints.maxWidth > 600;
        bool isDesktop = constraints.maxWidth > 1000;

        return Scaffold(
          backgroundColor: Colors.grey[50],
          body: SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: CustomScrollView(
                slivers: [
                  _buildHeaderSection(isTablet),
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _buildCategoryChips(isTablet),
                        const SizedBox(height: 25),
                        _buildRestaurantSection(
                          title: "Featured Restaurants",
                          icon: Icons.restaurant_menu,
                          items: _getRestaurantsList(),
                          isTablet: isTablet,
                          isDesktop: isDesktop,
                        ),
                        const SizedBox(height: 25),
                        _buildRestaurantSection(
                          title: "Top Picks For You",
                          icon: Icons.thumb_up_alt_outlined,
                          items: _getRestaurantsList2(),
                          isTablet: isTablet,
                          isDesktop: isDesktop,
                        ),
                        const SizedBox(height: 25),
                        _buildRestaurantSection(
                          title: "Best For Family",
                          icon: Icons.family_restroom_rounded,
                          items: _getRestaurantsList3(),
                          isTablet: isTablet,
                          isDesktop: isDesktop,
                        ),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ================= HEADER =================
  Widget _buildHeaderSection(bool isTablet) {
    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.all(isTablet ? 24 : 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color(0xFFFF6B00), orangeColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: orangeColor.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildHeader(isTablet),
            const SizedBox(height: 20),
            _buildSearchBar(isTablet),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isTablet) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage('https://i.imgur.com/fz3zX8I.png'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello, User! 👋",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isTablet ? 22 : 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "What would you like to eat today?",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: isTablet ? 15 : 13,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.notifications_outlined,
            color: Colors.white,
            size: 26,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar(bool isTablet) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Find Restaurants",
          hintStyle: TextStyle(
            color: Colors.grey[400],
            fontSize: isTablet ? 15 : 13,
          ),
          prefixIcon: Icon(Icons.search, color: orangeColor, size: 22),
          suffixIcon: Icon(Icons.tune, color: orangeColor, size: 22),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ================= CATEGORIES =================
  Widget _buildCategoryChips(bool isTablet) {
    final categories = [
      {'icon': Icons.local_pizza, 'label': 'Pizza'},
      {'icon': Icons.ramen_dining, 'label': 'Noodles'},
      {'icon': Icons.lunch_dining, 'label': 'Burger'},
      {'icon': Icons.rice_bowl, 'label': 'Asian'},
      {'icon': Icons.cake, 'label': 'Dessert'},
    ];

    return SizedBox(
      height: isTablet ? 50 : 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final c = categories[index];
          final isActive = index == 0;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              gradient: isActive
                  ? LinearGradient(
                      colors: [const Color(0xFFFF6B00), orangeColor],
                    )
                  : null,
              color: isActive ? null : Colors.white,
              border: isActive ? null : Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: isActive
                      ? orangeColor.withOpacity(0.3)
                      : Colors.grey.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  c['icon'] as IconData,
                  size: 18,
                  color: isActive ? Colors.white : orangeColor,
                ),
                const SizedBox(width: 6),
                Text(
                  c['label'] as String,
                  style: TextStyle(
                    color: isActive ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: isTablet ? 14 : 12,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ================= SECTIONS =================
  Widget _buildRestaurantSection({
    required String title,
    required IconData icon,
    required List<Map<String, String>> items,
    required bool isTablet,
    required bool isDesktop,
  }) {
    double cardWidth = isDesktop ? 220 : (isTablet ? 180 : 160);
    double imageHeight = isTablet ? 140 : 120;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [const Color(0xFFFF6B00), orangeColor],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: isTablet ? 22 : 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: Row(
                children: [
                  Text("View all", style: TextStyle(color: orangeColor)),
                  const SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, color: orangeColor, size: 14),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: imageHeight + 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            separatorBuilder: (_, __) => const SizedBox(width: 15),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return _RestaurantCard(
                image: item['image']!,
                name: item['name']!,
                rating: item['rating']!,
                distance: item['distance']!,
                cuisine: item['cuisine']!,
                width: cardWidth,
                height: imageHeight,
              );
            },
          ),
        ),
      ],
    );
  }

  // Dummy restaurant data
  List<Map<String, String>> _getRestaurantsList() => [
    {
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
      'name': 'Mi Tierra',
      'rating': '4.9',
      'distance': '1.2 km',
      'cuisine': 'Mexican',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=400',
      'name': 'Marfa Burrito',
      'rating': '4.8',
      'distance': '0.8 km',
      'cuisine': 'Fast Food',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1551218808-94e220e084d2?w=400',
      'name': 'Pura Brasa',
      'rating': '4.9',
      'distance': '2.1 km',
      'cuisine': 'BBQ',
    },
  ];

  List<Map<String, String>> _getRestaurantsList2() => [
    {
      'image':
          'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400',
      'name': "Tom's BBQ",
      'rating': '4.7',
      'distance': '1.5 km',
      'cuisine': 'BBQ',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=400',
      'name': 'Maido',
      'rating': '4.5',
      'distance': '3.2 km',
      'cuisine': 'Japanese',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=400',
      'name': "Elena's",
      'rating': '4.8',
      'distance': '0.9 km',
      'cuisine': 'Italian',
    },
  ];

  List<Map<String, String>> _getRestaurantsList3() => [
    {
      'image':
          'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400',
      'name': 'Curry Boys',
      'rating': '4.6',
      'distance': '1.8 km',
      'cuisine': 'Indian',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1553621042-f6e147245754?w=400',
      'name': 'Swirls',
      'rating': '4.5',
      'distance': '2.5 km',
      'cuisine': 'Dessert',
    },
  ];
}

// ================= RESTAURANT CARD =================
class _RestaurantCard extends StatelessWidget {
  final String image, name, rating, distance, cuisine;
  final double width, height;

  const _RestaurantCard({
    required this.image,
    required this.name,
    required this.rating,
    required this.distance,
    required this.cuisine,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final orangeColor = const Color(0xFFFF8C00);

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              image,
              height: height,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: height,
                color: Colors.grey[300],
                child: Icon(Icons.restaurant, color: orangeColor, size: 40),
              ),
            ),
          ),
          // Info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star, color: orangeColor, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(Icons.location_on, color: Colors.grey[500], size: 14),
                    const SizedBox(width: 4),
                    Text(
                      distance,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  cuisine,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
