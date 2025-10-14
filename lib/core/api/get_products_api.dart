import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../models/product_model.dart';



class ProductApi{

  static final dio = Dio();
  static Future<List<ProductsModel>> getProducts() async {
    final response = await dio.get('https://fakestoreapi.com/products');
    if (response.statusCode == 200) {
      debugPrint("${response.data.runtimeType}");
      List<dynamic> dataList = response.data;

      final res =  dataList.map((element) => ProductsModel.fromJson(element)).toList();
      debugPrint("response=> $res");
      return res;
      // return ProductsModel.fromJson(jsonDecode(response.data) as Map<String, dynamic>);
    } else {
      throw Exception('Failed to load data');
    }
  }
}