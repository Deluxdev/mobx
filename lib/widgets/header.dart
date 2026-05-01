import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_data.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kYellow,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: const Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white,
                child: Text("FP", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ),
              SizedBox(width: 12),
              Expanded(child: SearchBar()),
              SizedBox(width: 12),
              Icon(Icons.notifications_none_outlined, size: 28),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 16),
              SizedBox(width: 4),
              Text("Enviar para Rua CL-01 00 >", style: TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: "Buscar no Mercado Livre",
          hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
          prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
          suffixIcon: Icon(Icons.camera_alt_outlined, color: Colors.grey, size: 20),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 8),
        ),
      ),
    );
  }
}

class CategoryBar extends StatelessWidget {
  const CategoryBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      color: kYellow,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (_, i) => _CategoryItem(label: categories[i], selected: i == 0),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({required this.label, required this.selected});
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontSize: 13, color: Colors.black87)),
          if (selected)
            Container(
              height: 2,
              width: 20,
              margin: const EdgeInsets.only(top: 2),
              color: Colors.black,
            ),
        ],
      ),
    );
  }
}
