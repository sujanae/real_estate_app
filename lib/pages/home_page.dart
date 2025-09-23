import 'package:flutter/material.dart';
import 'package:real_estate_app/components/my_nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Market Place")),
      body: SafeArea(child: Center(child: Text("Home Page!"))),
      bottomNavigationBar: MyNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 99) {
            print("Add button pressed");
          } else {
            setState(() {
              _selectedIndex = index;
            });
          }
        },
      ),
    );
  }
}
