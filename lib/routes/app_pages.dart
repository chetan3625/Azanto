import 'package:get/get.dart';

import '../Controller/bottom_nav_controller.dart';
import '../Controller/login_controller.dart';
import '../Utils/bottom_bar/bottom_bar.dart';
import '../View/login_view.dart';
import '../View/pages/cart_page.dart';
import '../View/pages/home_page.dart';
import '../View/pages/profile_page.dart';
import '../View/pages/search_page.dart';
import '../View/pages/statistics_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.bottomBar,
      page: () => const BottomBar(),
      binding: BindingsBuilder(() {
        Get.put(BottomNavController());
      }),
    ),
    GetPage(
      name: Routes.statistics,
      page: () => const StatisticsPage(),
    ),
    GetPage(
      name: Routes.search,
      page: () => const SearchPage(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const HomePage(),
    ),
    GetPage(
      name: Routes.cart,
      page: () => const CartPage(),
    ),
    GetPage(
      name: Routes.profile,
      page: () => const ProfilePage(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.put(LoginController());
      }),
    ),
  ];
}
