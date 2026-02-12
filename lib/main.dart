import 'package:flutter/material.dart';
import 'package:ticket_app/landing_page.dart';
import 'package:ticket_app/receipt_page.dart';
import 'home_page.dart';
import 'payment_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ticketing App',
      home: LandingPage(),
      routes: {
        '/landingpage': (context) => const LandingPage(),
        '/homepage': (context) => const HomePage(),
        '/payment': (context) => const PaymentPage(),
        '/receipt': (context) => const ReceiptPage(),
      },
    );
  }
}
