import 'package:flutter/material.dart';
import '../../Constants/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      alignment: Alignment.center,
      child: const Text(
        'Profile Page',
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }
}
