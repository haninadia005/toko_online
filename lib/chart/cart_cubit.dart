// lib/chart/cart_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  // Menambah produk ke keranjang
  void addToCart(Product product) {
    final updated = List<Product>.from(state.items)..add(product);
    emit(state.copyWith(items: updated));
  }

  // Menghapus produk berdasarkan index
  void removeAt(int index) {
    final updated = List<Product>.from(state.items)..removeAt(index);
    emit(state.copyWith(items: updated));
  }

  // Mengosongkan keranjang
  void clearCart() {
    emit(const CartState(items: []));
  }
}