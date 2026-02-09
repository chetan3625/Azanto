import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../Controller/bottom_nav_controller.dart';
import '../../Constants/app_colors.dart';

class BottomBar extends GetView<BottomNavController> {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    const inactive = Color(0xFFA6B6C9);
    return Obx(
      () => Scaffold(
        backgroundColor: AppColors.black,
        body: controller.pages[controller.currentIndex.value],
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.black,
            boxShadow: [
              const BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.35),
                blurRadius: 12,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(5, (index) {
              final isSelected = controller.currentIndex.value == index;
              final iconData = [
                LucideIcons.clipboardList,
                LucideIcons.search,
                LucideIcons.home,
                LucideIcons.shoppingBag,
                Icons.person,
              ][index];
              final labels = ['Statics', 'Search', 'Home', 'Cart', 'Profile'];

              final color = isSelected ? AppColors.accentYellow : inactive;

              return GestureDetector(
                onTap: () => controller.changeTab(index),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 4,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        iconData,
                        size: 24,
                        color: color,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        labels[index],
                        style: GoogleFonts.abel(
                          color: color,
                          fontSize: 13,
                          // fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
