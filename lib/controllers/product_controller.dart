import 'package:get/get.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductController extends GetxController {
  final products = <Product>[].obs;
  final searchResults = <Product>[].obs;
  final categories = <String>[].obs;
  final selectedProduct = Rxn<Product>();
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final isSearching = false.obs;
  final searchQuery = ''.obs;
  final selectedCategory = ''.obs;
  final errorMessage = ''.obs;

  final totalProducts = 0.obs;
  final currentSkip = 0.obs;
  final limit = 20;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
    fetchCategories();
  }

  Future<void> fetchProducts({bool loadMore = false}) async {
    try {
      if (loadMore) {
        isLoadingMore.value = true;
      } else {
        isLoading.value = true;
        currentSkip.value = 0;
        products.clear();
      }
      errorMessage.value = '';

      final result = await ApiService.getProducts(
        limit: limit,
        skip: currentSkip.value,
      );

      final List<Product> fetchedProducts = result['products'];
      totalProducts.value = result['total'];

      if (loadMore) {
        products.addAll(fetchedProducts);
      } else {
        products.value = fetchedProducts;
      }

      currentSkip.value += limit;
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Gagal memuat produk: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  Future<void> loadMoreProducts() async {
    if (!isLoadingMore.value && products.length < totalProducts.value) {
      await fetchProducts(loadMore: true);
    }
  }

  Future<void> fetchProductById(int id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      selectedProduct.value = await ApiService.getProductById(id);
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Gagal memuat detail produk',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> searchProducts(String query) async {
    try {
      if (query.isEmpty) {
        searchResults.clear();
        isSearching.value = false;
        return;
      }

      isSearching.value = true;
      searchQuery.value = query;
      errorMessage.value = '';

      final results = await ApiService.searchProducts(query);
      searchResults.value = results;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isSearching.value = false;
    }
  }

  Future<void> fetchCategories() async {
    try {
      categories.value = await ApiService.getCategories();
    } catch (e) {}
  }

  Future<void> fetchProductsByCategory(String category) async {
    try {
      isLoading.value = true;
      selectedCategory.value = category;
      errorMessage.value = '';

      if (category.isEmpty) {
        await fetchProducts();
        return;
      }

      final results = await ApiService.getProductsByCategory(category);
      products.value = results;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshProducts() async {
    selectedCategory.value = '';
    await fetchProducts();
  }
}
