import '../models/product_model.dart';

class WishlistItem {
  final int? id;
  final int productId;
  final String title;
  final double price;
  final String thumbnail;
  final String createdAt;

  WishlistItem({
    this.id,
    required this.productId,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.createdAt,
  });

  factory WishlistItem.fromProduct(Product product) {
    return WishlistItem(
      productId: product.id,
      title: product.title,
      price: product.discountedPrice,
      thumbnail: product.thumbnail,
      createdAt: DateTime.now().toIso8601String(),
    );
  }

  factory WishlistItem.fromMap(Map<String, dynamic> map) {
    return WishlistItem(
      id: map['id'],
      productId: map['productId'],
      title: map['title'],
      price: map['price'],
      thumbnail: map['thumbnail'],
      createdAt: map['createdAt'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'title': title,
      'price': price,
      'thumbnail': thumbnail,
      'createdAt': createdAt,
    };
  }
}
