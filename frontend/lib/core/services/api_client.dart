import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';

class ApiClient {
  ApiClient(this._storage);
  final FlutterSecureStorage _storage;
  Future<Map<String, String>> _headers() async {
    final token = await _storage.read(key: 'accessToken');
    return {'Content-Type': 'application/json', if (token != null) 'Authorization': 'Bearer $token'};
  }
  Future<dynamic> get(String path, [Map<String, String>? params]) async {
    final uri = Uri.parse('${AppConfig.apiBaseUrl}$path').replace(queryParameters: params);
    final res = await http.get(uri, headers: await _headers());
    return _decode(res);
  }
  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    final res = await http.post(Uri.parse('${AppConfig.apiBaseUrl}$path'), headers: await _headers(), body: jsonEncode(body));
    return _decode(res);
  }
  Future<dynamic> patch(String path, Map<String, dynamic> body) async {
    final res = await http.patch(Uri.parse('${AppConfig.apiBaseUrl}$path'), headers: await _headers(), body: jsonEncode(body));
    return _decode(res);
  }
  dynamic _decode(http.Response res) {
    final data = res.body.isEmpty ? null : jsonDecode(res.body);
    if (res.statusCode >= 400) throw ApiException(data?['error']?['message'] ?? 'Request failed');
    return data;
  }
}
class ApiException implements Exception { ApiException(this.message); final String message; @override String toString() => message; }
