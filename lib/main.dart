import 'package:flutter/material.dart';
import 'Screens/portfolio_screen.dart';

void main() {
  runApp(MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Portfolio',
      home: PortfolioScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
