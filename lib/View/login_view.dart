import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controller/login_controller.dart';
import '../Constants/app_colors.dart';
import '../Utils/app_text_styles.dart';
import '../Widgets/primary_button.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/login_bg.jpg', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.overlayTop, AppColors.overlayBottom],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(),
                    Text('NO MORE EXCUSES |', style: AppTextStyles.headline),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.accentYellow,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Text('DO IT NOW', style: AppTextStyles.badge),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Achieve your fitness goals with our expert trainers! '
                      'Join us for personalized workouts that get results',
                      style: AppTextStyles.body,
                    ),
                    const SizedBox(height: 24),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0x26D9D9D9), // glass blur effect
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: PrimaryButton(
                                  label: 'SIGN IN',
                                  background: AppColors.darkButton,
                                  textColor: AppColors.greyText,
                                  onPressed: controller.onSignIn,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: PrimaryButton(
                                  label: 'SIGN UP',
                                  background: AppColors.accentYellow,
                                  textColor: AppColors.black,
                                  onPressed: controller.onSignUp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
