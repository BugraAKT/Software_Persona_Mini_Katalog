import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String url = "https://dummyjson.com/products";

  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List list = data['products']; // kritik nokta

      return list.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("API error");
    }
  }
}
