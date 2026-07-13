class CartItem {
  final int? id;
  final int productId;
  final String title;
  final double price;
  int quantity;
  final String thumbnail;
  final String createdAt;

  CartItem({
    this.id,
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.thumbnail,
    required this.createdAt,
  });

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      productId: map['productId'],
      title: map['title'],
      price: map['price'].toDouble(),
      quantity: map['quantity'],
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
      'quantity': quantity,
      'thumbnail': thumbnail,
      'createdAt': createdAt,
    };
  }

  double get totalPrice => price * quantity;
}
