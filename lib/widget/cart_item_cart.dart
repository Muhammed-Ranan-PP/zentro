import 'package:flutter/material.dart';

import '../themes/app_theme.dart';

class CartItemCard extends StatelessWidget {
  final String product;
  final VoidCallback onRemove;

  const CartItemCard({
    super.key,
    required this.product,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(15),
            ),
            child:  Icon(
              Icons.shopping_bag_outlined,
              color: AppTheme.primary,
              size: 30,
            ),
          ),

           SizedBox(width: 15),

          Expanded(
            child: Text(
              product,
              style:  TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),

          IconButton(
            onPressed: onRemove,
            icon:  Icon(Icons.delete_outline, color: Colors.redAccent),
          ),
        ],
      ),
    );
  }
}
