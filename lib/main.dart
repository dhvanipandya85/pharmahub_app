import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(PharmaHubApp());
}

class PharmaHubApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PharmaHub',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: LoginPage(),
    );
  }
}
