import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  static List<Map<String, dynamic>> cartItems = [];

  @override
  Widget build(BuildContext context) {
    double total = 0;
    for (var item in cartItems) {
      total += item["price"];
    }

    return Scaffold(
      appBar: AppBar(title: Text("Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(cartItems[index]["name"]),
                  subtitle: Text("₹ ${cartItems[index]["price"]}"),
                );
              },
            ),
          ),
          Text("Total: ₹ $total",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          ElevatedButton(
            child: Text("Proceed to Payment"),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Payment Successful!")),
              );
              cartItems.clear();
            },
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
