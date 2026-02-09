import 'package:flutter/material.dart';
import 'theme.dart';
import 'pages/onboarding_page.dart';
import 'pages/calculator_page.dart';
import 'pages/history_page.dart';
import 'pages/about_page.dart';

void main() {
  runApp(const BlueCalcApp());
}

class BlueCalcApp extends StatelessWidget {
  const BlueCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BlueCalc',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      initialRoute: '/',
      routes: {
        '/': (_) => const OnboardingPage(),
        '/calculator': (_) => const CalculatorPage(),
        '/history': (_) => const HistoryPage(),
        '/about': (_) => const AboutPage(),
      },
    );
  }
}
