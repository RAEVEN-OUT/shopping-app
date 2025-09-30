import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/cart_provider.dart';
import 'package:shopping_app/global_variables.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    print(Provider.of<CartProvider>(context).cart);
    return Scaffold(
      appBar: AppBar(title: Text('Cart'), centerTitle: true),
      body: ListView.builder(
        itemCount: cart.length,
        itemBuilder: (context, index) {
           final cartItem=cart[index];
           String size=cartItem['size'].toString();
           return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(cartItem['image'] as String),
              radius: 30,
            ),
            title: Text(cartItem['title'] as String,style: Theme.of(context).textTheme.titleMedium,),
            subtitle: Text('Size: $size',style: Theme.of(context).textTheme.bodySmall,),
            trailing: IconButton(onPressed: () {}, icon: Icon(Icons.delete,color: const Color.fromARGB(255, 98, 7, 0),)),
           );
        },
      ),
    );
  }
}
