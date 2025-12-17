import 'package:flutter/material.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/cart_provider.dart';
import 'package:myapp/screens/auth/cart_screen.dart';
import 'package:myapp/screens/auth/message_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Product> products = [
    Product(
      id: '1',
      name: 'Ryzen 5 5600X',
      price: 8999,
      image: 'assets/cpu.png',
      quantity: 0,
      category: 'CPU',
      description:
          '6-Core 12-Thread processor, ideal for gaming and multitasking.',
    ),
    Product(
      id: '2',
      name: 'RTX 3060',
      price: 18999,
      image: 'assets/gpu.png',
      quantity: 0,
      category: 'GPU',
      description: '12GB GDDR6 graphics card for high-performance gaming.',
    ),
    Product(
      id: '3',
      name: '16GB DDR4 RAM',
      price: 3499,
      image: 'assets/ram.png',
      quantity: 0,
      category: 'RAM',
      description: 'High-speed memory for smooth multitasking and gaming.',
    ),
    Product(
      id: '4',
      name: '750W Power Supply',
      price: 4299,
      image: 'assets/psu.png',
      quantity: 0,
      category: 'Power Supply',
      description: 'Reliable 80+ certified PSU for stable power delivery.',
    ),
    Product(
      id: '5',
      name: 'B550 Motherboard',
      price: 6999,
      image: 'assets/motherboard.png',
      quantity: 0,
      category: 'Motherboard',
      description: 'Supports Ryzen CPUs with PCIe 4.0 support.',
    ),
    Product(
      id: '6',
      name: 'Mechanical Keyboard',
      price: 2499,
      image: 'assets/keyboard.png',
      quantity: 0,
      category: 'Peripherals',
      description: 'Durable mechanical keyboard with RGB lighting.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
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
                hintText: 'Search...',
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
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
                icon: Icon(Icons.shopping_bag_outlined),
              ),
              if (cart.itemCount > 0)
                Positioned(
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.white,
                    child: Text(
                      '${cart.itemCount}',
                      style: TextStyle(color: Colors.lightGreen, fontSize: 12),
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
            icon: Icon(Icons.message_sharp),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Center(child: Text('Home Page'))],
      ),
    );
  }
}
