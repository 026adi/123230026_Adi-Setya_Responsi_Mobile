import 'package:get/get.dart';

import '../model/product_model.dart';
import '../service/api_service.dart';

class ProductController extends GetxController {
  var isLoading = false.obs;

  var products = <ProductModel>[].obs;

  var detailProduct = Rxn<ProductModel>();

  @override
  void onInit() {
    getProducts();

    super.onInit();
  }

  void getProducts() async {
    try {
      isLoading(true);

      final result =
          await ApiService.getProducts();

      products.assignAll(result);
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading(false);
    }
  }

  void getDetail(int id) async {
    try {
      detailProduct.value = null;

      isLoading(true);

      final result =
          await ApiService.getDetailProduct(id);

      detailProduct.value = result;
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading(false);
    }
  }
}