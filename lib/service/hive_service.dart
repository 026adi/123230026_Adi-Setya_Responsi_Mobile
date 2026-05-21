import 'package:hive/hive.dart';
import '../model/product_model.dart';

class HiveService {
  static const String cartBox = "cartBox";

  static Future<void> addToCart(ProductModel product) async {
    final box = Hive.box<ProductModel>(cartBox);

    box.put(product.id, product);
  }

  static List<ProductModel> getCart() {
    final box = Hive.box<ProductModel>(cartBox);

    return box.values.toList();
  }

  static void removeCart(int id) {
    final box = Hive.box<ProductModel>(cartBox);

    box.delete(id);
  }

  static bool isInCart(int id) {
    final box = Hive.box<ProductModel>(cartBox);

    return box.containsKey(id);
  }

  static int cartCount() {
    final box = Hive.box<ProductModel>(cartBox);

    return box.length;
  }
}