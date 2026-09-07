import 'dart:convert';
import 'dart:io';

import 'package:amazonclonewithadmin/constants/error_handling.dart';
import 'package:amazonclonewithadmin/constants/global_variables.dart';
import 'package:amazonclonewithadmin/constants/utils.dart';
import 'package:amazonclonewithadmin/models/product_model.dart';
import 'package:amazonclonewithadmin/providers/user_provider.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class AdminServices {
  void sellProduct({
    required BuildContext context,
    required String name,
    required String description,
    required double price,
    required double quantity,
    required String category,
    required List<File> images,
  }) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    try {
      final cloudinary = CloudinaryPublic('c79cvqhe', 'amazon-clone');
      List<String> imageUrls = [];

      for (int i = 0; i < images.length; i++) {
        CloudinaryResponse res = await cloudinary.uploadFile(
          CloudinaryFile.fromFile(images[i].path, folder: name),
        );
        imageUrls.add(res.secureUrl);
      }

      ProductModel product = ProductModel(
        name: name,
        description: description,
        quantity: quantity,
        images: imageUrls,
        category: category,
        price: price,
      );
      http.Response res = await  http.post(
        Uri.parse('$uri/admin/add-product'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': userProvider.user.token
        },
        body: product.toJson()
      );
      httpErrorHandler(
        response: res,
        context: context,
        onSuccess: () {
          showSnackBar(context, 'Product Added Successfully!');
          Navigator.pop(context);
        },
      );
    } catch (e) {
      showSnackBar(context, e.toString());
    }
  }


  //get all the products
  Future <List<ProductModel>> getAllProducts(BuildContext context)  async{
       final userProvider = Provider.of<UserProvider>(context, listen: false);
       List <ProductModel> productList = [];


    try{
      http.Response res = await  http.get(Uri.parse('$uri/admin/get-products'), headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': userProvider.user.token
        },);
httpErrorHandler(response: res, context: context, onSuccess: () {

  for( int i = 0; i< jsonDecode(res.body).length; i++) {
    productList.add(
ProductModel.fromJson(jsonEncode(jsonDecode(res.body)[i]) )
    );
  }
});
    } catch(e) {
      showSnackBar(context, e.toString());
    }


    return productList;

  }
}
