import 'package:flutter/material.dart';

class WishlistView extends StatefulWidget {
  const WishlistView({super.key});

  @override
  State<WishlistView> createState() => _WishlistViewState();
}

class _WishlistViewState extends State<WishlistView> {
  String viewMode = 'grid'; // 'grid' or 'list'

  final List<Map<String, dynamic>> wishlistItems = [
    {
      'title': 'Four Seasons Jakarta',
      'location': 'SCBD, Jakarta Selatan',
      'rating': 4.9,
      'price': 'Rp 4.500.000',
      'priceUnit': '/malam',
      'image':
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400',
      'category': 'Luxury Hotel',
      'isFavorite': true,
    },
    {
      'title': 'Locavore Restaurant',
      'location': 'Ubud, Bali',
      'rating': 5.0,
      'price': 'Rp 1.200.000',
      'priceUnit': '/orang',
      'image':
          'https://images.unsplash.com/photo-1559339352-11d035aa65de?w=400',
      'category': 'Fine Dining',
      'isFavorite': true,
    },
    {
      'title': 'Mandarin Oriental',
      'location': 'Thamrin, Jakarta Pusat',
      'rating': 4.8,
      'price': 'Rp 3.800.000',
      'priceUnit': '/malam',
      'image':
          'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=400',
      'category': 'Luxury Hotel',
      'isFavorite': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // breakpoint responsif
        bool isTablet = constraints.maxWidth > 600;
        bool isDesktop = constraints.maxWidth > 1000;

        return Scaffold(
          backgroundColor: Colors.grey.shade50,
          body: SafeArea(
            child: Column(
              children: [
                _buildHeader(isTablet),
                Expanded(
                  child: wishlistItems.isEmpty
                      ? _buildEmptyState()
                      : viewMode == 'grid'
                      ? _buildGridView(isTablet, isDesktop)
                      : _buildListView(isTablet),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 24 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wishlist',
                    style: TextStyle(
                      fontSize: isTablet ? 32 : 26,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${wishlistItems.length} tempat favorit',
                    style: TextStyle(
                      fontSize: isTablet ? 16 : 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  _buildViewModeButton(Icons.grid_view_rounded, 'grid'),
                  const SizedBox(width: 8),
                  _buildViewModeButton(Icons.view_list_rounded, 'list'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  color: Colors.grey.shade500,
                  size: isTablet ? 22 : 18,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Cari di wishlist...',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: isTablet ? 16 : 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewModeButton(IconData icon, String mode) {
    final isActive = viewMode == mode;
    return GestureDetector(
      onTap: () {
        setState(() {
          viewMode = mode;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFFF7B00) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.white : Colors.grey.shade600,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border_rounded,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'Wishlist Kosong',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tambahkan tempat favorit Anda',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }

  Widget _buildGridView(bool isTablet, bool isDesktop) {
    int crossAxisCount = 2;
    if (isTablet) crossAxisCount = 3;
    if (isDesktop) crossAxisCount = 4;

    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: isTablet ? 0.8 : 0.7,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: wishlistItems.length,
      itemBuilder: (context, index) {
        return _buildGridCard(wishlistItems[index], isTablet);
      },
    );
  }

  Widget _buildListView(bool isTablet) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: wishlistItems.length,
      itemBuilder: (context, index) {
        return _buildListCard(wishlistItems[index], isTablet);
      },
    );
  }

  Widget _buildGridCard(Map<String, dynamic> item, bool isTablet) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              item['image'],
              height: isTablet ? 160 : 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title'],
                    style: TextStyle(
                      fontSize: isTablet ? 16 : 14,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1A1A1A),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['location'],
                    style: TextStyle(
                      fontSize: isTablet ? 12 : 11,
                      color: Colors.grey.shade600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Text(
                    item['price'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF7B00),
                    ),
                  ),
                  Text(
                    item['priceUnit'],
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListCard(Map<String, dynamic> item, bool isTablet) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(16),
            ),
            child: Image.network(
              item['image'],
              height: isTablet ? 140 : 120,
              width: isTablet ? 160 : 120,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(isTablet ? 16 : 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title'],
                    style: TextStyle(
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1A1A1A),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['location'],
                    style: TextStyle(
                      fontSize: isTablet ? 14 : 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['price'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF7B00),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
