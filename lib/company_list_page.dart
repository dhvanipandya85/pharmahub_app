import 'package:flutter/material.dart';
import 'product_list_page.dart';
import 'cart_page.dart';

class CompanyListPage extends StatelessWidget {
  final List<String> companies = [
    "Sun Pharma",
    "Cipla",
    "Dr. Reddy's",
    "Lupin"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pharmaceutical Companies"),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: companies.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(companies[index]),
              leading: Icon(Icons.local_pharmacy),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ProductListPage(companyName: companies[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
