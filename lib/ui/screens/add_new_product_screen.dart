import 'package:flutter/material.dart';

class AddNewProductScreen extends StatefulWidget {
  const AddNewProductScreen({super.key});

  static const String name = '/add_new_product';

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}
class _AddNewProductScreenState extends State<AddNewProductScreen> {

  final TextEditingController _nameTEcontroller = TextEditingController();
  final TextEditingController _priceTEcontroller = TextEditingController();
  final TextEditingController _totalPriceTEcontroller = TextEditingController();
  final TextEditingController _quantityTEcontroller = TextEditingController();
  final TextEditingController _imageTEcontroller = TextEditingController();
  final TextEditingController _codeTEcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add New Product')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: _buildProductForm(),
        ),
      ),
    );
  }

  Widget _buildProductForm() {
    return Form(
        child: Column(
          children: [
            TextFormField(
              controller: _nameTEcontroller,
              decoration: InputDecoration(
                hintText: 'Name',
                labelText: 'Product Name',
              ),
              validator: (String? value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Enter your product name';
                }
                return null;
              },
            ),

            TextFormField(
              controller: _priceTEcontroller,
              decoration: InputDecoration(
                hintText: 'Price',
                labelText: 'Product Price',
              ),
              validator: (String? value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Enter your product price';
                }
                return null;
              },
            ),

            TextFormField(
              controller: _priceTEcontroller,
              decoration: InputDecoration(
                hintText: 'Total price',
                labelText: 'Product Total price',
              ),
              validator: (String? value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Enter your Total name';
                }
                return null;
              },
            ),

            TextFormField(
              controller: _quantityTEcontroller,
              decoration: InputDecoration(
                hintText: 'Quantity',
                labelText: 'Product Quantity',
              ),
              validator: (String? value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Enter your product quantity';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _codeTEcontroller,
              decoration: InputDecoration(
                hintText: 'Code',
                labelText: 'Product Code',
              ),
              validator: (String? value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Enter your product code';
                }
                return null;
              },
            ),

            TextFormField(
              controller: _imageTEcontroller,
              decoration: InputDecoration(
                hintText: 'Image URl',
                labelText: 'Product Image',
              ),
              validator: (String? value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Enter your product image url';
                }
                return null;
              },
            ),
            const SizedBox(height: 16,),
            ElevatedButton(onPressed: (){}, child: const Text('Add Product'))
          ],
        ),
      );
  }

  @override
  void dispose() {
    _nameTEcontroller.dispose();
    _priceTEcontroller.dispose();
    _quantityTEcontroller.dispose();
    _totalPriceTEcontroller.dispose();
    _codeTEcontroller.dispose();
    _imageTEcontroller.dispose();
    super.dispose();
  }
}
