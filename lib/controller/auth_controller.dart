import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';
import '../service/auth_service.dart';

class AuthController extends GetxController {
  TextEditingController emailC = TextEditingController();
  TextEditingController passwordC = TextEditingController();

  void login() async {
    if (emailC.text.isEmpty || passwordC.text.isEmpty) {
      Get.snackbar("Error", "Semua field wajib diisi");
      return;
    }

    await AuthService.saveLogin(emailC.text);

    Get.offAllNamed(AppRoutes.mainNavigation);
  }

  void logout() async {
    await AuthService.logout();

    Get.offAllNamed(AppRoutes.login);
  }
}