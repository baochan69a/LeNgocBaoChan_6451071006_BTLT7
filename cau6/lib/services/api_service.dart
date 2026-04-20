import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static Future<List<Product>> searchProducts(String keyword) async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products/search?q=$keyword'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List products = data['products'];
      return products.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception('Search failed');
    }
  }
}
