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
      //home: ProductListScreen(),
      initialRoute: '/',
      routes: {
        '/': (context) => const ProductListScreen(),
        //'/add_new_product' : (context)=> const AddNewProductScreen(),
        AddNewProductScreen.name: (context) => AddNewProductScreen(),
        UpdateProductScreen.name: (context) => const UpdateProductScreen(),
      },
    );
  }
}
