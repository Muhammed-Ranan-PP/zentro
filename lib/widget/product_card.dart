import 'package:flutter/material.dart';

import '../themes/app_theme.dart';
import 'custom_button.dart';

class ProductCard extends StatelessWidget {
  final String product;
  final VoidCallback onAdd;

  const ProductCard({super.key, required this.product, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    IconData productIcon;
    List<Color> gradientColors;

    if (product == "Phones") {
      productIcon = Icons.phone_iphone;

      gradientColors = [
        Color.fromARGB(255, 40, 90, 180),
        Color.fromARGB(255, 25, 45, 100),
      ];
    } else if (product == "Apple") {
      productIcon = Icons.apple;

      gradientColors = [
        Color.fromARGB(255, 40, 140, 90),
        Color.fromARGB(255, 20, 80, 50),
      ];
    } else {
      productIcon = Icons.auto_awesome;

      gradientColors = [
        Color.fromARGB(255, 180, 75, 130),
        Color.fromARGB(255, 100, 35, 75),
      ];
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradientColors),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Icon(productIcon, size: 50, color: Colors.white),
              ),
            ),
          ),

          SizedBox(height: 10),

          Text(
            product,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 12),

          CustomButton(title: "Add to Cart", onPressed: onAdd),
        ],
      ),
    );
  }
}
