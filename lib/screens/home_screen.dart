import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/banners.dart';
import '../widgets/quick_actions.dart';
import '../widgets/product_grid.dart';
import '../widgets/nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Header(),
              CategoryBar(),
              MainBanner(),
              MeliPlusBanner(),
              QuickActions(),
              UnifiedProductGrid(),
              SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomBar(),
      floatingActionButton: const CartFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
