import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/cart_controller.dart';
import '../model/product_model.dart';
import '../routes/app_routes.dart';

class DetailPage extends StatelessWidget {
  DetailPage({super.key});

  final CartController cartController =
      Get.find();

  @override
  Widget build(BuildContext context) {

    final ProductModel product =
        Get.arguments as ProductModel;

    final bool isCart =
        cartController.isInCart(
      product.id,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        title: const Text(
          "Detail Product",
        ),

        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(
                AppRoutes.cart,
              );
            },
            icon: const Icon(
              Icons.shopping_cart,
            ),
          ),
        ],
      ),

      body: Column(
        children: [

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Container(
                    height: 350,
                    width: double.infinity,

                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

                    color: Colors.white,

                    child: Image.network(
                      product.image,
                      fit: BoxFit.contain,
                    ),
                  ),

                  Padding(
                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(
                          product.title,

                          style:
                              const TextStyle(
                            fontSize: 24,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 15,
                        ),

                        Text(
                          "\$${product.price}",

                          style:
                              const TextStyle(
                            fontSize: 24,
                            color: Colors.green,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Row(
                          children: [

                            const Icon(
                              Icons.star,
                              color:
                                  Colors.orange,
                            ),

                            const SizedBox(
                              width: 5,
                            ),

                            Text(
                              product.rate
                                  .toString(),
                            ),

                            const SizedBox(
                              width: 5,
                            ),

                            Text(
                              "(${product.count} Review)",
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 25,
                        ),

                        const Text(
                          "Deskripsi Produk",

                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Text(
                          product.description,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            width: double.infinity,

            padding:
                const EdgeInsets.all(15),

            child: ElevatedButton(
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    isCart
                        ? Colors.grey
                        : Colors.green,

                minimumSize:
                    const Size(
                  double.infinity,
                  55,
                ),
              ),

              onPressed: () {

                if (!isCart) {

                  cartController.addCart(
                    product,
                  );

                  Get.snackbar(
                    "Berhasil",
                    "Produk masuk keranjang",
                  );
                }
              },

              child: Text(
                isCart
                    ? "Sudah di Keranjang"
                    : "Masukkan ke Keranjang",

                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}