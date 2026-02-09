import 'package:flutter/material.dart';
import '../../Constants/app_colors.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      alignment: Alignment.center,
      child: const Text(
        'Cart Page',
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }
}
