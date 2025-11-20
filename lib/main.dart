import 'package:counter_app/screens/counter_page.dart';
import 'package:counter_app/screens/form_page.dart';
import 'package:counter_app/screens/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      routes: {
        '/counter': (context) => const CounterPage(),
        '/form': (context) => const FormPage(),
      },
    );
  }
}
