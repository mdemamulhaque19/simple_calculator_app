import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AddNewProductScreen extends StatefulWidget {
  const AddNewProductScreen({super.key});

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<AddNewProductScreen> {
  bool _addProductInProgress = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _productCodeController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _unitPriceController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Product'),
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
                  validator: (String? value){
                    if(value?.trim().isEmpty ?? true){
                      return 'Product name is required';
                    }
                    return null;
                  }
                ),
                TextFormField(
                  controller: _productCodeController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      hintText: 'Product Code',
                      labelText: 'Product Code'
                  ),
                    validator: (String? value){
                      if(value?.trim().isEmpty ?? true){
                        return 'Product code is required';
                      }
                      return null;
                    }
                ),
                TextFormField(
                  controller: _quantityController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      hintText: 'Quantity',
                      labelText: 'Quantity'
                  ),
                    validator: (String? value){
                      if(value?.trim().isEmpty ?? true){
                        return 'Product quantity is required';
                      }
                      return null;
                    }
                ),
                TextFormField(
                  controller: _unitPriceController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                      hintText: 'Unit Price',
                      labelText: 'Unit Price'
                  ),
                    validator: (String? value){
                      if(value?.trim().isEmpty ?? true){
                        return 'Product unit price is required';
                      }
                      return null;
                    }
                ),
                TextFormField(
                  controller: _imageUrlController,
                  decoration: InputDecoration(
                      hintText: 'Image Url',
                      labelText: 'Image Url'
                  ),
                    validator: (String? value){
                      if(value?.trim().isEmpty ?? true){
                        return 'Product image url is required';
                      }
                      return null;
                    }

                ),
                SizedBox(height: 10,),
                Visibility(
                  visible: _addProductInProgress == false,
                  replacement: Center(
                    child: CircularProgressIndicator(),
                  ),
                  child: FilledButton(
                    onPressed: _onTapAddProductButton,
                    child: Text('Add Product'),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onTapAddProductButton() async {
    if(!_formKey.currentState!.validate()){
      return;
    }
    _addProductInProgress = true;
    setState(() {

    });
    // Prepare URI to request
    Uri uri = Uri.parse('https://crud.teamrabbil.com/api/v1/CreateProduct');
    // Prepare data
    int totalPrice = int.parse(_unitPriceController.text) * int.parse(_quantityController.text);
    Map<String, dynamic> requestBody = {
      "ProductName": _productNameController.text.trim(),
      "ProductCode": int.parse(_productCodeController.text.trim()),
      "Img": _imageUrlController.text.trim(),
      "Qty": int.parse(_quantityController.text.trim()),
      "UnitPrice": int.parse(_unitPriceController.text.trim()),
      "TotalPrice": totalPrice
    };
    // Request with data
    Response response = await post(
        uri,
        headers: {
          'Content-Type': 'application/json'
        },
        body: jsonEncode(requestBody)
    );
    print(response.statusCode);
    print(response.body);

    if(response.statusCode == 200){
      final decodedJson = jsonDecode(response.body);
      if (decodedJson['status'] == 'success'){
        _clearTextFields();
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
            content: Text('Product added successfully')
            )
        );

      }
      else{
        String errorMessage = decodedJson['message'];
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(errorMessage)
            )
        );
      }
    }
    _addProductInProgress = false;
    setState(() {});

  }
  void _clearTextFields() {
    _productNameController.clear();
    _productCodeController.clear();
    _quantityController.clear();
    _unitPriceController.clear();
    _imageUrlController.clear();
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
