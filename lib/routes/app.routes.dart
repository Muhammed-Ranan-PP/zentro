import 'package:flutter/material.dart';

import '../screens/product_screen.dart';
import '../screens/cart_screen.dart';

class AppRoutes {
  static String home = '/';
  static String cart = '/cart';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => ProductScreen(),
    cart: (context) => CartScreen(),
  };
}
