import 'package:get/get.dart';
import '../models/product_model.dart';
import '../models/wishlist_item_model.dart';
import '../services/database_service.dart';

class WishlistController extends GetxController {
  final wishlistItems = <WishlistItem>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadWishlist();
  }

  Future<void> loadWishlist() async {
    isLoading.value = true;
    try {
      final items = await DatabaseService.getWishlistItems();
      wishlistItems.value = items;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal memuat wishlist: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  bool isWishlisted(int productId) {
    return wishlistItems.any((item) => item.productId == productId);
  }

  Future<void> toggleWishlist(Product product) async {
    try {
      final isCurrentlyWishlisted = isWishlisted(product.id);

      if (isCurrentlyWishlisted) {
        await DatabaseService.deleteWishlistItem(product.id);
        wishlistItems.removeWhere((item) => item.productId == product.id);

        Get.snackbar(
          'Dihapus',
          '${product.title} dihapus dari wishlist',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 1),
        );
      } else {
        final newItem = WishlistItem.fromProduct(product);
        await DatabaseService.insertWishlistItem(newItem);
        wishlistItems.insert(0, newItem);

        Get.snackbar(
          'Ditambahkan',
          '${product.title} ditambahkan ke wishlist ❤️',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 1),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengubah wishlist: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
