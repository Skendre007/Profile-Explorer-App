import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class RandomUserApi {
  static const String baseUrl = 'https://randomuser.me/api/?results=20';

  Future<List<UserModel>> fetchUsers() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List results = jsonData['results'];
      return results.map((data) => UserModel.fromJson(data)).toList();
    } else {
      throw Exception('Failed to fetch users (status ${response.statusCode})');
    }
  }
}
