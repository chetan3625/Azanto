import 'package:flutter/material.dart';
import '../../Constants/app_colors.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      alignment: Alignment.center,
      child: const Text(
        'Statistics Page',
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }
}
