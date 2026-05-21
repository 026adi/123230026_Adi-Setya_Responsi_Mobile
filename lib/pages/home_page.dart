import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/product_controller.dart';
import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final ProductController productController =
      Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        title: const Text(
          "Shopedia",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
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

      body: Obx(() {
        if (productController.isLoading.value) {
          return const Center(
            child:
                CircularProgressIndicator(),
          );
        }

        if (productController.products.isEmpty) {
          return const Center(
            child: Text(
              "Data produk kosong",
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(15),

          itemCount:
              productController.products.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 0.65,
          ),

          itemBuilder: (context, index) {
            final product =
                productController.products[index];

            return GestureDetector(
              onTap: () {
                Get.toNamed(
                  AppRoutes.detail,

                  arguments:
                      product,
                );
              },

              child: Container(
                padding:
                    const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(15),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withOpacity(0.05),

                      blurRadius: 6,

                      offset:
                          const Offset(0, 3),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Expanded(
                      child: Center(
                        child: Image.network(
                          product.image,

                          fit: BoxFit.contain,

                          errorBuilder:
                              (
                                context,
                                error,
                                stackTrace,
                              ) {
                            return const Icon(
                              Icons.image,
                              size: 80,
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      product.title,

                      maxLines: 2,

                      overflow:
                          TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontWeight:
                            FontWeight.bold,

                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    Text(
                      "\$${product.price}",

                      style: const TextStyle(
                        color: Colors.green,

                        fontWeight:
                            FontWeight.bold,

                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),

                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 16,
                        ),

                        const SizedBox(
                          width: 5,
                        ),

                        Text(
                          product.rate
                              .toString(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}