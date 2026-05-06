import 'package:flutter/material.dart';
import 'package:belajarlks/pages/payment.dart';
import 'package:belajarlks/pages/profile.dart';

class Product {
  final String name;
  final String priceText;
  final String imageUrl;
  final double rating;
  final int price;
  int quantity;

  Product({
    required this.name,
    required this.priceText,
    required this.imageUrl,
    required this.rating,
    required this.price,
    this.quantity = 0,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Data produk sampel
  final List<Product> _products = [
    Product(name: 'Fanta Orange', priceText: 'Rp. 7.000', price: 7000, imageUrl: 'assets/images/fanta_orange.png', rating: 4.8, quantity: 2),
    Product(name: 'Fanta Strawberry', priceText: 'Rp. 7.000', price: 7000, imageUrl: 'assets/images/fanta_strawberry.png', rating: 4.8, quantity: 0),
    Product(name: 'Oreo', priceText: 'Rp. 2.000', price: 2000, imageUrl: 'assets/images/oreo.png', rating: 4.8, quantity: 1),
    Product(name: 'Coca-Cola', priceText: 'Rp. 7.000', price: 7000, imageUrl: 'assets/images/coca_cola.png', rating: 4.8, quantity: 1),
  ];

  // Fungsi untuk menghitung total harga secara dinamis
  int get _calculateTotalPrice {
    return _products.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan IndexedStack agar saat pindah halaman, data di halaman Produk tidak ter-reset
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildProductPage(), // Indeks 0
          const ProfileScreen(), // Indeks 1
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  // Widget yang memuat konten halaman Produk (kode lama dipindah ke sini)
  Widget _buildProductPage() {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopBanner(),
          _buildProductTitleAndSearch(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                return _buildProductCard(_products[index]);
              },
            ),
          ),
          _buildCheckoutSection(),
        ],
      ),
    );
  }

  // --- KODE TAMPILAN TIDAK DIUBAH ---

  Widget _buildTopBanner() {
    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.storefront, color: Color(0xFFD32F2F), size: 28),
          ),
          const SizedBox(width: 16),
          const Text(
            'LKS MART',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A467F),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductTitleAndSearch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Produk',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A467F),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFEBEBEB),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Text('Cari Item', style: TextStyle(color: Colors.grey, fontSize: 12)),
                SizedBox(width: 6),
                Icon(Icons.search, color: Colors.grey, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                product.imageUrl,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 70,
                    height: 70,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported, color: Colors.grey),
                  );
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Color(0xFFFFD600), size: 16),
                          const SizedBox(width: 2),
                          Text(
                            product.rating.toString(),
                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.priceText,
                    style: const TextStyle(color: Color(0xFF757575), fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildQuantityButton(Icons.remove, () {
                        setState(() {
                          if (product.quantity > 0) {
                            product.quantity -= 1;
                          }
                        });
                      }),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          product.quantity.toString(),
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                      ),
                      _buildQuantityButton(Icons.add, () {
                        setState(() {
                          product.quantity++;
                        });
                      }),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFFBBDEFB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.add_shopping_cart, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityButton(IconData icon, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF757575), width: 1),
        ),
        child: Icon(icon, size: 16, color: const Color(0xFF757575)),
      ),
    );
  }

  Widget _buildCheckoutSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Total Belanja  : ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A467F)),
              ),
              Text(
                'Rp $_calculateTotalPrice',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFFBF9B30)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                final selectedProducts = _products.where((p) => p.quantity > 0).toList();
                if (selectedProducts.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Pilih minimal 1 produk terlebih dahulu!'),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentScreen(products: selectedProducts),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF34A853),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                elevation: 0,
              ),
              child: const Text(
                'Bayar Sekarang',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Produk'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
      currentIndex: _selectedIndex,
      selectedItemColor: const Color(0xFF1A467F),
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,
      elevation: 10,
      onTap: _onItemTapped,
    );
  }
}

// Widget Halaman Profil Sederhana
