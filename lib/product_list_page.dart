import 'package:flutter/material.dart';
import 'cart_page.dart';

class ProductListPage extends StatelessWidget {
  final String companyName;

  ProductListPage({required this.companyName});

  final List<Map<String, dynamic>> products = [
    {"name": "Paracetamol", "price": 20},
    {"name": "Aspirin", "price": 15},
    {"name": "Vitamin C", "price": 30},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(companyName)),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(products[index]["name"]),
              subtitle: Text("₹ ${products[index]["price"]}"),
              trailing: ElevatedButton(
                child: Text("Add"),
                onPressed: () {
                  CartPage.cartItems.add(products[index]);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Added to Cart")),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
