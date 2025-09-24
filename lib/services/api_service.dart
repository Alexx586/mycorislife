import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/app_config.dart';

class ApiService {
  static const _storage = FlutterSecureStorage();

  /// Envoie une requête POST avec gestion d'erreur améliorée
  static Future<http.Response> post(String path, Map<String, dynamic> body, {bool withAuth = false}) async {
    final uri = Uri.parse('${AppConfig.baseUrl}$path');
    print('Making POST request to: ${uri.toString()}'); // Debug URL

    try {
      // Headers de base
      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json', // Force la réponse en JSON
      };

      // Ajout du token si nécessaire
      if (withAuth) {
        final token = await _storage.read(key: 'auth_token'); // Changé à 'auth_token' pour match AuthService
        if (token != null) {
          headers['Authorization'] = 'Bearer $token';
        }
      }

      final response = await http.post(
        uri,
        headers: headers,
        body: jsonEncode(body),
      ).timeout(const Duration(seconds: 10), onTimeout: () => throw Exception('Requête timeout - Vérifiez backend ou réseau'));

      // Debug limité (snippet seulement pour éviter log HTML complet)
      _logResponse(response);

      // Gestion des erreurs HTTP
      if (response.statusCode >= 400) {
        throw HttpException(
          statusCode: response.statusCode,
          body: response.body,
        );
      }

      return response;
    } catch (e) {
      print('API Error: $e'); // Log erreur
      rethrow;
    }
  }

  /// Affiche les logs détaillés (snippet body)
  static void _logResponse(http.Response response) {
    final bodySnippet = response.body.length > 200 ? response.body.substring(0, 200) + '...' : response.body;
    print('''
    |======= API RESPONSE =======|
    URL: ${response.request?.url}
    Status: ${response.statusCode}
    Headers: ${response.headers}
    Body snippet: $bodySnippet
    |===========================|
    ''');
  }
}

class HttpException implements Exception {
  final int statusCode;
  final String body;

  HttpException({required this.statusCode, required this.body});

  @override
  String toString() => 'HTTP $statusCode: ${body.length > 50 ? body.substring(0, 50) + '...' : body}';
}