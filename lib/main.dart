import 'package:flutter/material.dart';
import 'constants/app_colors.dart';
import 'screens/home_screen.dart';

void main() => runApp(const MercadoLivreApp());

class MercadoLivreApp extends StatelessWidget {
  const MercadoLivreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mercado Livre Clone',
      theme: ThemeData(
        scaffoldBackgroundColor: kBg,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomeScreen(),
    );
  }
}
