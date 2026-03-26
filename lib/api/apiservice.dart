import 'dart:convert';

import 'package:http/http.dart' as http;

class Apiservice {
  static const _apikey = '5738722bd5514724964120406260801';
  final String _url =
      'https://api.weatherapi.com/v1/forecast.json?key=$_apikey&q=howrah&days=7';

  Future<Map<String, dynamic>> fetchData() async {
    try {
      final uri = Uri.parse(_url);
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final body = response.body;
        final json = jsonDecode(body);
        return json;
      } else {
        throw Exception('check your mobile network or try leter');
      }
    } on Exception catch (e) {
      throw 'check your mobile network or try leter$e';
    } catch (e) {
      throw 'check your mobile network or try leter$e';
    }
  }
}
