import 'package:flutter/material.dart';
class CartProvider with ChangeNotifier{
  final List<Map<String,dynamic>> cart=[];
  void addToCart(Map<String,dynamic> item){
    cart.add(item);
    notifyListeners();
  }
  void removeFromCart(Map<String,dynamic> item){
    cart.remove(item);
    notifyListeners();
  }
  List<Map<String,dynamic>> get getCartItems=>cart;
}