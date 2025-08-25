import 'package:crud_app/models/product.dart';
import 'package:crud_app/ui/screens/add_new_product_screen.dart';
import 'package:crud_app/ui/screens/product_list_screen.dart';
import 'package:crud_app/ui/screens/update_product_screen.dart';
import 'package:flutter/material.dart';

class CRUDApp extends StatefulWidget {
  const CRUDApp({super.key});

  @override
  State<CRUDApp> createState() => _CRUDAppState();
}

class _CRUDAppState extends State<CRUDApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      onGenerateRoute: (RouteSettings settings) {
        late Widget widget;
        if (settings.name == '/') {
          widget = ProductListScreen();
        } else if (settings.name == AddNewProductScreen.name) {
          widget = AddNewProductScreen();
        } else if (settings.name == UpdateProductScreen.name) {
          final Product product = settings.arguments as Product;
          widget = UpdateProductScreen(product: product);
        }
        return MaterialPageRoute(
          builder: (context) {
            return widget;
          },
        );
      },
    );
  }
}
