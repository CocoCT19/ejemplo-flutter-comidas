import 'package:app_recetas/pantallas/splash.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash(),
      theme: ThemeData(
        primaryColor: Colors.deepOrange,
        appBarTheme: AppBarTheme(
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      ),
    );
  }
}
