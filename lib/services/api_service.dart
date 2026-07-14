import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';

  // Dummy Security Token (Kriteria 10: Security API Call)
  static const Map<String, String> _headers = {
    'Authorization': 'Bearer DUMMY_SECURE_TOKEN_UAS',
    'Content-Type': 'application/json',
  };
  static Future<Map<String, dynamic>> getProducts({
    int limit = 20,
    int skip = 0,
  }) async {
    final allowedCategories = [
      'smartphones',
      'laptops',
      'tablets',
      'mobile-accessories',
    ];
    final List<Product> allProducts = [];
    final responses = await Future.wait(
      allowedCategories.map(
        (cat) => http.get(Uri.parse('$baseUrl/products/category/$cat'), headers: _headers),
      ),
    );

    for (var response in responses) {
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final products = (data['products'] as List)
            .map((item) => Product.fromJson(item))
            .toList();
        allProducts.addAll(products);
      }
    }

    final paginatedProducts = allProducts.skip(skip).take(limit).toList();
    return {
      'products': paginatedProducts,
      'total': allProducts.length,
      'skip': skip,
      'limit': limit,
    };
  }

  static Future<Product> getProductById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$id'), headers: _headers);

    if (response.statusCode == 200) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat detail produk: ${response.statusCode}');
    }
  }

  static Future<List<Product>> searchProducts(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl/products/search?q=$query'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final allowedCategories = [
        'smartphones',
        'laptops',
        'tablets',
        'mobile-accessories',
      ];

      return (data['products'] as List)
          .map((item) => Product.fromJson(item))
          .where((product) => allowedCategories.contains(product.category))
          .toList();
    } else {
      throw Exception('Gagal mencari produk: ${response.statusCode}');
    }
  }

  static Future<List<String>> getCategories() async {
    return ['smartphones', 'laptops', 'tablets', 'mobile-accessories'];
  }

  static Future<List<Product>> getProductsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/products/category/$category'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['products'] as List)
          .map((item) => Product.fromJson(item))
          .toList();
    } else {
      throw Exception('Gagal memuat produk kategori: ${response.statusCode}');
    }
  }
}
