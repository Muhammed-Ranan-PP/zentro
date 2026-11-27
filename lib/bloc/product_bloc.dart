import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zentro/bloc/product_event.dart';
import 'package:zentro/bloc/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc()
    : super(
        ProductState(
          products: ["Iphone", "Samsung", "Realme", "Vivo", "IQOO", "POCO"],
          cart: [],
        ),
      ) {

    on<AddToCart>((event, emit) {
      final updatedCart = List<String>.from(state.cart);
      updatedCart.add(event.product);
      emit(ProductState(products: state.products, cart: updatedCart));

    });

    on<RemoveFromCart>((event, emit) {
      final updatedCart = List<String>.from(state.cart);
      updatedCart.remove(event.product);
      emit(ProductState(products: state.products, cart: updatedCart));

    });
  }
}
