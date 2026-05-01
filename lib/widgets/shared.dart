import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class PriceText extends StatelessWidget {
  const PriceText({
    super.key,
    required this.integer,
    required this.decimal,
    required this.integerSize,
  });

  final String integer, decimal;
  final double integerSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("R\$ ", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        Text(integer, style: TextStyle(fontSize: integerSize, fontWeight: FontWeight.bold)),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(decimal, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

class DiscountBadge extends StatelessWidget {
  const DiscountBadge({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(color: kGreen, borderRadius: BorderRadius.circular(3)),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class FullBadge extends StatelessWidget {
  const FullBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.bolt, size: 14, color: kGreen),
        Text(
          "FULL",
          style: TextStyle(
            color: kGreen,
            fontSize: 11,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}
