import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'controller/auth_controller.dart';
import 'controller/cart_controller.dart';
import 'controller/product_controller.dart';
import 'model/product_model.dart';
import 'pages/login_page.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'service/auth_service.dart';
import 'service/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(ProductModelAdapter());

  await Hive.openBox<ProductModel>(HiveService.cartBox);

  Get.put(AuthController());
  Get.put(ProductController());
  Get.put(CartController());

  bool isLogin = await AuthService.isLogin();

  runApp(MyApp(isLogin: isLogin));
}

class MyApp extends StatelessWidget {
  final bool isLogin;

  const MyApp({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:
          isLogin ? AppRoutes.mainNavigation : AppRoutes.login,
      getPages: AppPages.pages,
      home: LoginPage(),
    );
  }
}