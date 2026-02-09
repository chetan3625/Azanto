import 'package:flutter/material.dart';
import '../../Constants/app_colors.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      alignment: Alignment.center,
      child: const Text(
        'Search Page',
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }
}
