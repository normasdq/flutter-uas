import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../controllers/wishlist_controller.dart';
import '../theme/app_theme.dart';
import '../models/product_model.dart';
import '../controllers/product_controller.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistController = Get.find<WishlistController>();
    final productController = Get.find<ProductController>();

    return Scaffold(
      backgroundColor: AppTheme.primaryDark,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: AppTheme.textPrimary,
                      size: 20,
                    ),
                    onPressed: () => Get.back(),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Wishlist ❤️',
                    style: GoogleFonts.poppins(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Obx(() {
                if (wishlistController.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.accentCyan,
                    ),
                  );
                }

                if (wishlistController.wishlistItems.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 80,
                          color: AppTheme.textMuted.withValues(alpha: 0.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Wishlist kamu masih kosong',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  itemCount: wishlistController.wishlistItems.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = wishlistController.wishlistItems[index];

                    return Container(
                      decoration: AppTheme.glassCard,
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CachedNetworkImage(
                              imageUrl: item.thumbnail,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Shimmer.fromColors(
                                baseColor: AppTheme.cardDark,
                                highlightColor: AppTheme.secondaryDark,
                                child: Container(color: AppTheme.cardDark),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: AppTheme.cardDark,
                                child: const Icon(
                                  Icons.broken_image,
                                  color: AppTheme.textMuted,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '\$${item.price.toStringAsFixed(2)}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.accentCyan,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.favorite,
                                  color: AppTheme.accentRed,
                                ),
                                onPressed: () {
                                  final dummyProduct = Product(
                                    id: item.productId,
                                    title: item.title,
                                    description: '',
                                    price: item.price,
                                    discountPercentage: 0,
                                    rating: 0,
                                    stock: 0,
                                    brand: '',
                                    category: '',
                                    thumbnail: item.thumbnail,
                                    images: [],
                                  );
                                  wishlistController.toggleWishlist(
                                    dummyProduct,
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.remove_red_eye,
                                  color: AppTheme.accentCyan,
                                ),
                                onPressed: () {
                                  productController.fetchProductById(
                                    item.productId,
                                  );
                                  Get.toNamed('/product-detail');
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
