import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  // ---------------- GET ----------------
  Future<dynamic> get(
      String url, {
        Map<String, String>? headers,
      }) async {
    final response = await _client.get(
      Uri.parse(url),
      headers: headers ?? _defaultHeaders(),
    );

    return _handleResponse(response);
  }

  // ---------------- POST ----------------
  Future<dynamic> post(
      String url, {
        Map<String, String>? headers,
        dynamic body,
      }) async {
    final response = await _client.post(
      Uri.parse(url),
      headers: headers ?? _defaultHeaders(),
      body: jsonEncode(body),
    );

    return _handleResponse(response);
  }

  // ---------------- PUT ----------------
  Future<dynamic> put(
      String url, {
        Map<String, String>? headers,
        dynamic body,
      }) async {
    final response = await _client.put(
      Uri.parse(url),
      headers: headers ?? _defaultHeaders(),
      body: jsonEncode(body),
    );

    return _handleResponse(response);
  }

  // ---------------- DELETE ----------------
  Future<dynamic> delete(
      String url, {
        Map<String, String>? headers,
      }) async {
    final response = await _client.delete(
      Uri.parse(url),
      headers: headers ?? _defaultHeaders(),
    );

    return _handleResponse(response);
  }

  // ---------------- Helpers ----------------
  Map<String, String> _defaultHeaders() => {
    "Content-Type": "application/json",
    "Accept": "application/json",
  };

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        "API Error: ${response.statusCode} - ${response.body}",
      );
    }
  }
}
