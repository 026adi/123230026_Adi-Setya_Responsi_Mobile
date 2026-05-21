import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/cart_controller.dart';
import '../routes/app_routes.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final CartController cartController = Get.find();

  @override
  Widget build(BuildContext context) {
    cartController.getCart();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang"),
      ),
      body: Obx(() {
        if (cartController.carts.isEmpty) {
          return const Center(
            child: Text("Keranjang kosong"),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: cartController.carts.length,
          itemBuilder: (context, index) {
            final product =
                cartController.carts[index];

            return GestureDetector(
              onTap: () {
                Get.toNamed(
                  AppRoutes.detail,
                  arguments: product.id,
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 15),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 70,
                      height: 70,
                      child: Image.network(
                        product.image,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.title,
                            maxLines: 2,
                            overflow:
                                TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "\$${product.price}",
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.orange,
                                size: 16,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                product.rate.toString(),
                              )
                            ],
                          )
                        ],
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        cartController.removeCart(
                          product.id,
                        );
                      },
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                    )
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