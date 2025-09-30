import 'package:flutter/material.dart';
import 'package:shopping_app/body.dart';
import 'package:shopping_app/cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int currentPage=0;
  List<Widget> pages=[
    Body(),
    CartPage()
  ];
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body:IndexedStack(
        index: currentPage,
        children: [
          ...pages
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 0,
        unselectedFontSize: 0,
        iconSize:28 ,
        onTap: (value){
          setState(() {
            currentPage=value;
          });
        },
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        currentIndex:currentPage,items: [
        BottomNavigationBarItem(icon:Icon(Icons.home),label:'Home'),
        BottomNavigationBarItem(icon:Icon(Icons.add_shopping_cart),label:'cart' ),
      ]),
    );
  }
}
