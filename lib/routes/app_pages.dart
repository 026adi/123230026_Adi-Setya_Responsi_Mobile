import 'package:get/get.dart';

import '../pages/cart_page.dart';
import '../pages/detail_page.dart';
import '../pages/login_page.dart';
import '../pages/main_navigation_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
    ),

    GetPage(
      name: AppRoutes.mainNavigation,
      page: () => const MainNavigationPage(),
    ),

    GetPage(
      name: AppRoutes.detail,
      page: () => DetailPage(),
    ),

    GetPage(
      name: AppRoutes.cart,
      page: () => CartPage(),
    ),
  ];
}