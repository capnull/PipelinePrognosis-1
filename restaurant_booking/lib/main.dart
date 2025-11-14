import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/booking_provider.dart';
import 'pages/page1_user_details.dart';
import 'pages/page2_menu_selection.dart';
import 'pages/page3_payment.dart';
import 'pages/page4_reviews.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => BookingProvider(),
      child: MaterialApp(
        title: 'Restaurant Booking',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.orange,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const Page1UserDetails(),
          '/menu': (context) => const Page2MenuSelection(),
          '/payment': (context) => const Page3Payment(),
          '/reviews': (context) => const Page4Reviews(),
        },
      ),
    );
  }
}
