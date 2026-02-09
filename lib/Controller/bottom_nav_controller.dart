import 'package:get/get.dart';

import '../View/pages/cart_page.dart';
import '../View/pages/home_page.dart';
import '../View/pages/profile_page.dart';
import '../View/pages/search_page.dart';
import '../View/pages/statistics_page.dart';

class BottomNavController extends GetxController {
  final currentIndex = 2.obs; // default to Home

  final pages = const [
    StatisticsPage(),
    SearchPage(),
    HomePage(),
    CartPage(),
    ProfilePage(),
  ];

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
