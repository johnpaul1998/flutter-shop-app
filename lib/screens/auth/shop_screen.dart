import 'package:flutter/material.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/cart_provider.dart';
import 'package:myapp/screens/auth/cart_screen.dart';
import 'package:myapp/screens/auth/message_screen.dart';
import 'package:provider/provider.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'CPU',
    'GPU',
    'RAM',
    'Power Supply',
    'Motherboard',
    'Peripherals',
  ];
  final List<Product> products = [
    Product(
      id: '1',
      name: 'Ryzen 5 5600X',
      price: 8999,
      image: 'assets/cpu_ryzen.webp',
      quantity: 0,
      category: 'CPU',
      description:
          '6-Core 12-Thread processor, ideal for gaming and multitasking.',
    ),
    Product(
      id: '2',
      name: 'RTX 3060',
      price: 18999,
      image: 'assets/rtx_3060.webp',
      quantity: 0,
      category: 'GPU',
      description: '12GB GDDR6 graphics card for high-performance gaming.',
    ),
    Product(
      id: '3',
      name: '16GB DDR4 RAM',
      price: 3499,
      image: 'assets/16gb_ddr4_ram.webp',
      quantity: 0,
      category: 'RAM',
      description: 'High-speed memory for smooth multitasking and gaming.',
    ),
    Product(
      id: '4',
      name: '750W Power Supply',
      price: 4299,
      image: 'assets/power_suppy_750.jpg',
      quantity: 0,
      category: 'Power Supply',
      description: 'Reliable 80+ certified PSU for stable power delivery.',
    ),
    Product(
      id: '5',
      name: 'B550 Motherboard',
      price: 6999,
      image: 'assets/b550m.jpg',
      quantity: 0,
      category: 'Motherboard',
      description: 'Supports Ryzen CPUs with PCIe 4.0 support.',
    ),
    Product(
      id: '6',
      name: 'Mechanical Keyboard',
      price: 2499,
      image: 'assets/keyboard.jpg',
      quantity: 0,
      category: 'Peripherals',
      description: 'Durable mechanical keyboard with RGB lighting.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    final filteredProducts = selectedCategory == 'All'
        ? products
        : products.where((p) => p.category == selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SizedBox(
            height: 40,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartScreen()),
                  );
                },
                icon: const Icon(Icons.shopping_bag_outlined),
              ),
              if (cart.itemCount > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.lightGreen,
                    child: Text(
                      '${cart.itemCount}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MessageScreen()),
              );
            },
            icon: const Icon(Icons.message_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔽 Dropdown
          Padding(
            padding: const EdgeInsets.all(12),
            child: DropdownButton<String>(
              value: selectedCategory,
              isExpanded: true,
              items: categories.map((category) {
                return DropdownMenuItem(value: category, child: Text(category));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
            ),
          ),

          // 📦 Product list
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, //
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.62,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];

                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🖼 Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            product.image,
                            height: 110,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // 📦 Name
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        // 📝 Description
                        Text(
                          product.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // 💰 Price
                        Text(
                          '₱${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),

                        const Spacer(),

                        // 🛒 Button
                        SizedBox(
                          width: double.infinity,
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () {
                              cart.addItem(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${product.name} added to cart',
                                  ),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Add to Cart',
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
