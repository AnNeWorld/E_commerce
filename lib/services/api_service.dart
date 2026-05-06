import 'dart:convert';
import 'package:http/http.dart' as http ;
import '../models/product_model.dart';

class ApiService {
  static const String url ="https://dummyjson.com/products";

  static Future<List<ProductModel>>fetchProducts()async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode ==200){
      final data = json.decode(response.body);

      List products = data['products'];

      return products
          .map((e) => ProductModel.fromJson(e)).toList();
    }else{
      throw Exception("Failed to load products");
    }
  }
}