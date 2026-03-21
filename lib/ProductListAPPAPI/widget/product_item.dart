import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../models/product.dart';
import '../screen/update_product_screen.dart';
import '../utils/urls.dart';

class ProductItem extends StatefulWidget {
  const ProductItem({
    super.key, required this.product,
    required this.refreshProductList
  });

  final ProductModel product;
  final VoidCallback refreshProductList;

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {

  bool deleteInProgress = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Image.network(
          width: 30,
            widget.product.image,
          errorBuilder: (_, __, ___) {
              return Icon(Icons.error_outline,size: 30,);
          },
        ),
      ),
      title: Text(widget.product.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Code: ${widget.product.code}'),
          Row(
            spacing: 16,
            children: [
              Text('Quantity: ${widget.product.quantity}'),
              Text('Price: ${widget.product.unitPrice}'),
            ],
          )
        ],
      ),
      trailing: Visibility(
        visible: deleteInProgress == false,
        replacement: CircularProgressIndicator(),
        child: PopupMenuButton<ProductOptions>(
          itemBuilder: (context){
            return [
              PopupMenuItem(
                value: ProductOptions.update,
                child: Text('Update'),
              ),
              PopupMenuItem(
                value: ProductOptions.delete,
                child: Text('Delete'),
              ),
            ];
          },
          onSelected: (ProductOptions selectedOption) {
            if (selectedOption == ProductOptions.update) {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> UpdateProductScreen(
                  product: widget.product,
                    )
                  )
                );
            }else if(selectedOption == ProductOptions.delete){
              _deleteProduct();
            }
          }
          ),
      ),


    );
  }

  Future<void> _deleteProduct() async {
    deleteInProgress = true;
    setState(() {});

    Uri uri = Uri.parse(Urls.deleteProductsUrl(widget.product.id));

    Response response = await get(uri);

    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      widget.refreshProductList();

    }

    deleteInProgress = false;
    setState(() {});
  }
}

enum ProductOptions {
  update,
  delete;
}