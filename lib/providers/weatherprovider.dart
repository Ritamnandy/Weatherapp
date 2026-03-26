import 'package:flutter/material.dart';
import 'package:weather_app/api/apiservice.dart';

class Weatherprovider extends ChangeNotifier {
  final _api = Apiservice();
  Map<String, dynamic> _data = {};
  bool _isloading = false;
  String _error = '';

  bool get isloading => _isloading;
  Map<String, dynamic> get data => _data;
  String get error => _error;
  Future<void> getData() async {
    _isloading = true;
    notifyListeners();
    try {
      _data = await _api.fetchData();
    } catch (e) {
      _error = e.toString();
    }
    _isloading = false;
    notifyListeners();
  }
}
