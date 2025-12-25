// lib/chart/cart_state.dart
class Product {
  final String name;
  final int price;

  const Product({required this.name, required this.price});
}

class CartState {
  final List<Product> items;

  const CartState({this.items = const []});

  // Menghitung total item
  int get totalItems => items.length;

  // Menghitung total harga menggunakan fold
  int get totalPrice =>
      items.fold(0, (total, product) => total + product.price);

  // Method copyWith untuk immutability
  CartState copyWith({List<Product>? items}) {
    return CartState(items: items ?? this.items);
  }
}