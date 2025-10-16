import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../data/models/user_model.dart';

class UserProvider extends ChangeNotifier {
  List<UserModel> _users = [];
  final Set<String> _likedIds = {};
  bool _isLoading = false;
  bool _hasError = false;

  String _selectedCountry = 'All';

  List<UserModel> get users {
    if (_selectedCountry == 'All') return _users;
    return _users.where((u) => u.country == _selectedCountry).toList();
  }

  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get selectedCountry => _selectedCountry;

   Future<void> fetchUsers() async {
    _isLoading = true;
    _hasError = false;
    notifyListeners();

    const url = 'https://randomuser.me/api/?results=20';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'];
        _users = results.map((json) => UserModel.fromJson(json)).toList();
        _hasError = false;
      } else {
        _hasError = true;
      }
    } catch (e) {
      _hasError = true;
    }

    _isLoading = false;
    notifyListeners();
  }

   void toggleLike(String id) {
    if (_likedIds.contains(id)) {
      _likedIds.remove(id);
    } else {
      _likedIds.add(id);
    }
    notifyListeners();
  }

  bool isLiked(String id) => _likedIds.contains(id);

   Future<void> refresh() async {
    await fetchUsers();
  }

   void setCountryFilter(String country) {
    _selectedCountry = country;
    notifyListeners();
  }

   List<String> get countries {
    final all = _users.map((u) => u.country).toSet().toList();
    all.sort();
    return ['All', ...all];
  }
}
