import 'package:get/get.dart';
import '../models/cart_item_model.dart';
import '../services/database_service.dart';

class CartController extends GetxController {
  final cartItems = <CartItem>[].obs;
  final isLoading = false.obs;
  final totalPrice = 0.0.obs;
  final itemCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadCartItems();
  }

  Future<void> loadCartItems() async {
    try {
      isLoading.value = true;
      cartItems.value = await DatabaseService.getCartItems();
      _calculateTotals();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal memuat keranjang: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addToCart({
    required int productId,
    required String title,
    required double price,
    required String thumbnail,
    int quantity = 1,
  }) async {
    try {
      final cartItem = CartItem(
        productId: productId,
        title: title,
        price: price,
        quantity: quantity,
        thumbnail: thumbnail,
        createdAt: DateTime.now().toIso8601String(),
      );

      await DatabaseService.insertCartItem(cartItem);
      await loadCartItems();

      Get.snackbar(
        'Berhasil! 🛒',
        '$title ditambahkan ke keranjang',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal menambahkan ke keranjang: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> updateQuantity(int id, int newQuantity) async {
    try {
      if (newQuantity <= 0) {
        await removeFromCart(id);
        return;
      }

      await DatabaseService.updateCartItem(id, newQuantity);
      await loadCartItems();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengupdate quantity: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> incrementQuantity(int id) async {
    final item = cartItems.firstWhereOrNull((item) => item.id == id);
    if (item != null) {
      await updateQuantity(id, item.quantity + 1);
    }
  }

  Future<void> decrementQuantity(int id) async {
    final item = cartItems.firstWhereOrNull((item) => item.id == id);
    if (item != null) {
      if (item.quantity <= 1) {
        await removeFromCart(id);
      } else {
        await updateQuantity(id, item.quantity - 1);
      }
    }
  }

  Future<void> removeFromCart(int id) async {
    try {
      await DatabaseService.deleteCartItem(id);
      await loadCartItems();

      Get.snackbar(
        'Dihapus',
        'Item dihapus dari keranjang',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal menghapus item: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> clearCart() async {
    try {
      await DatabaseService.clearCart();
      await loadCartItems();

      Get.snackbar(
        'Berhasil',
        'Keranjang berhasil dikosongkan',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengosongkan keranjang: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  bool isInCart(int productId) {
    return cartItems.any((item) => item.productId == productId);
  }

  void _calculateTotals() {
    double total = 0.0;
    int count = 0;
    for (var item in cartItems) {
      total += item.totalPrice;
      count += item.quantity;
    }
    totalPrice.value = total;
    itemCount.value = count;
  }
}
