import 'package:get/get.dart';

import '../model/product_model.dart';
import '../service/hive_service.dart';

class CartController extends GetxController {
  var carts = <ProductModel>[].obs;

  @override
  void onInit() {
    getCart();
    super.onInit();
  }

  void getCart() {
    carts.assignAll(HiveService.getCart());
  }

  void addCart(ProductModel product) {
    HiveService.addToCart(product);

    getCart();

    update();
  }

  void removeCart(int id) {
    HiveService.removeCart(id);

    getCart();

    update();
  }

  bool isInCart(int id) {
    return HiveService.isInCart(id);
  }
}