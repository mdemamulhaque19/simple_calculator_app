import 'dart:convert';

import 'package:calculator_app/ProductListAPPAPI/models/product.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UpdateProductScreen extends StatefulWidget {
  const UpdateProductScreen({super.key, required this.product});

  final ProductModel product;

  @override
  State<UpdateProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<UpdateProductScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _productCodeController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _unitPriceController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  @override
  void initState(){
    super.initState();
    _productNameController.text = widget.product.name;
    _productCodeController.text = widget.product.code.toString();
    _quantityController.text = widget.product.quantity.toString();
    _unitPriceController.text = widget.product.unitPrice.toString();
    _imageUrlController.text = widget.product.image;



  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Product'),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 8,
              children: [
                TextFormField(
                  controller: _productNameController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      hintText: 'Product Name',
                      labelText: 'Product Name'
                  ),
                ),
                TextFormField(
                  controller: _productCodeController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      hintText: 'Product Code',
                      labelText: 'Product Code'
                  ),
                ),
                TextFormField(
                  controller: _quantityController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      hintText: 'Quantity',
                      labelText: 'Quantity'
                  ),
                ),
                TextFormField(
                  controller: _unitPriceController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      hintText: 'Unit Price',
                      labelText: 'Unit Price'
                  ),
                ),
                TextFormField(
                  controller: _imageUrlController,
                  decoration: InputDecoration(
                      hintText: 'Image Url',
                      labelText: 'Image Url'
                  ),

                ),
                SizedBox(height: 10,),
                FilledButton(onPressed: (){
                  _updateProduct();
                },
                  child: Text('Update'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _updateProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Uri uri = Uri.parse(
        'https://crud.teamrabbil.com/api/v1/UpdateProduct/${widget.product.id}');

    Map<String, dynamic> requestBody = {
      "Img": _imageUrlController.text.trim(),
      "ProductCode": _productCodeController.text.trim(),
      "ProductName": _productNameController.text.trim(),
      "Qty": _quantityController.text.trim(),
      "UnitPrice": _unitPriceController.text.trim(),
      "TotalPrice": (int.parse(_quantityController.text) *
          int.parse(_unitPriceController.text))
          .toString()
    };

    http.Response response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(requestBody),
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      if (jsonResponse['status'] == 'success') {
        if (mounted) {
          Navigator.pop(context, true);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Update failed')),
        );
      }
    }
  }

  @override
  void dispose(){
    _productNameController.dispose();
    _productCodeController.dispose();
    _quantityController.dispose();
    _unitPriceController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }
}
