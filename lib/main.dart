import 'package:flutter/material.dart';
import 'package:flutter_application_1/page_a.dart';
import 'package:flutter_application_1/pages/login_page.dart';
import 'package:flutter_application_1/pages/my_home_page.dart';
import 'package:flutter_application_1/pages/splash_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo - Tugas 4',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0055FF),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const MyHomePage(),
        '/page_a': (context) => const PageA(),
      },
    );
  }
}