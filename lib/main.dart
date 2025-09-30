import 'package:flutter/material.dart';
import 'package:shopping_app/home_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:(context)=>ChangeNotifier(),
      child: MaterialApp(
        title: 'Shopping App',
        theme: ThemeData(
          fontFamily: 'Lato',
          colorScheme: ColorScheme.fromSeed(
            seedColor: Color.fromRGBO(254, 206, 1, 1),
            primary: Color.fromRGBO(254, 206, 1, 1),
          ),
          appBarTheme: AppBarTheme(
            titleTextStyle: TextStyle(
                color: Colors.black, fontSize: 20),
            backgroundColor: Color.fromRGBO(255, 255, 255, 1),
            foregroundColor: Colors.black,
            elevation: 0,
          ),
          inputDecorationTheme: InputDecorationTheme(
            hintStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            prefixIconColor: Color.fromRGBO(119,119,119,1),
          ),
          textTheme: TextTheme(
            titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            titleMedium: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            titleSmall: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            bodySmall: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),
        home:HomePage()
      ),
    );
  }
}
