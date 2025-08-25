import 'dart:convert';

import 'package:crud_app/models/product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class UpdateProductScreen extends StatefulWidget {
  const UpdateProductScreen({super.key, required this.product});

  static const String name = '/update_product';

  final Product product;

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}
class _UpdateProductScreenState extends State<UpdateProductScreen> {

  final TextEditingController _nameTEcontroller = TextEditingController();
  final TextEditingController _priceTEcontroller = TextEditingController();
  final TextEditingController _totalPriceTEcontroller = TextEditingController();
  final TextEditingController _quantityTEcontroller = TextEditingController();
  final TextEditingController _imageTEcontroller = TextEditingController();
  final TextEditingController _codeTEcontroller = TextEditingController();
  bool _updateProductInProgress= false;


  @override
  void initState() {
    super.initState();
    _nameTEcontroller.text = widget.product.productName ?? '';
    _priceTEcontroller.text = widget.product.unitPrice ?? '';
    _totalPriceTEcontroller.text = widget.product.totalPrice ?? '';
    _quantityTEcontroller.text = widget.product.quantity ?? '';
    _nameTEcontroller.text = widget.product.productName ?? '';
    _imageTEcontroller.text = widget.product.image ?? '';
    _codeTEcontroller.text = widget.product.productCode ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Product')),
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
      // TODO. coplete form validation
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
              controller: _totalPriceTEcontroller,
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
            Visibility(
              visible: _updateProductInProgress == false,
              replacement: Center(
                child: CircularProgressIndicator(),
              ),
              child: ElevatedButton(onPressed: (){
                // TODO: check form validation
                _updateProduct();
              }, child: const Text('Update Product')),
            )
          ],
        ),
      );
  }

  Future<void> _updateProduct() async {
    _updateProductInProgress = true;
    setState(() {});
    Uri uri = Uri.parse(
        'https://crud.teamrabbil.com/api/v1/UpdateProduct/${widget.product.id}');
    
    Map<String, dynamic> requestBody = {
      "ProductName": _nameTEcontroller.text.trim(),
      "ProductCode": _codeTEcontroller.text.trim(),
      "Img": _imageTEcontroller.text.trim(),
      "UnitPrice": _priceTEcontroller.text.trim(),
      "Qty": _quantityTEcontroller.text.trim(),
      "TotalPrice": _totalPriceTEcontroller.text.trim(),
    };
    
    Response response = await post(uri,
        headers: {'Content-type': 'application/json'},
        body: jsonEncode(requestBody));
    print(response.statusCode);
    print(response.body);
    _updateProductInProgress: false;
    setState(() {});

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Product has been updated!'),),);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Product update failed! Try again'),),);
    }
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