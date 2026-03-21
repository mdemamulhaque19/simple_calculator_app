import 'dart:convert';

import 'package:calculator_app/ProductListAPPAPI/widget/product_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../models/product.dart';
import '../utils/urls.dart';
import 'add_new_product_screen.dart';

class ProductListApp extends StatefulWidget {
  const ProductListApp({super.key});

  @override
  State<ProductListApp> createState() => _ProductListAppState();
}

class _ProductListAppState extends State<ProductListApp> {
  final List<ProductModel> _productList = [];
  bool _getProductListInProgress = false;

  @override
  void initState(){
    super.initState();
    _getProductList();
  }

  Future<void> _getProductList() async {
    _productList.clear();
    _getProductListInProgress = true;
    setState(() {});
    Uri uri = Uri.parse(Urls.getProductsUrl);
    Response response = await get(uri);

    debugPrint(response.statusCode.toString());
    debugPrint(response.body );

    if (response.statusCode == 200){
      final decodeJson = jsonDecode(response.body);
      for (Map<String,dynamic> productJson in decodeJson['data']){
        ProductModel productModel = ProductModel.fromJson(productJson);
        _productList.add(productModel);
      }
    }
    _getProductListInProgress = false;
    setState(() {
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List'),
          actions:[
              IconButton(onPressed: (){
                _getProductList();
              },
                  icon: Icon(Icons.refresh))
          ]

      ),
        body: Visibility(
          visible: _getProductListInProgress == false,
          replacement: Center(
            child: CircularProgressIndicator(),
          ),
          child: ListView.separated(
              itemCount: _productList.length,
              itemBuilder: (context, index){
                return ProductItem(
                  product: _productList[index],
                  refreshProductList: (){
                    _getProductList();
                  },
                );
              },
              separatorBuilder: (context, index){
                return Divider(
                  indent: 70,
                );
              }
          ),
        ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=> AddNewProductScreen()));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
