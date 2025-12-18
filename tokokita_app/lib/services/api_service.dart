import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produk.dart';

class ApiService {
  //ini untuk emulaor Android
  //final String baseUrl = "http://10.0.2.2:8000/api";

  //Ini untuk Edge Developer
  final String baseUrl = "http://127.0.0.1:8000/api";

  Future<List<Produk>> fetchProduk() async {
    final response = await http.get(Uri.parse('$baseUrl/produk'));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((item) => Produk.fromJson(item)).toList();
    } else {
      throw Exception("Gagal memuat produk");
    }
  }

  addProduk(Map<String, Object> data) {}
}
