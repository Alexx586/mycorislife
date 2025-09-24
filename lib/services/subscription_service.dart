// services/subscription_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mycorislife/config/app_config.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mycorislife/models/subscription.dart';

class SubscriptionService {
  static const String baseUrl = AppConfig.baseUrl;
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<http.Response> createSubscription(Map<String, dynamic> subscriptionData) async {
    final token = await storage.read(key: 'token');
    
    print('BaseURL: $baseUrl');
    
    final response = await http.post(
     Uri.parse('$baseUrl/subscriptions/create'), 
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(subscriptionData),
    );
    
    return response;
  }

   Future<http.Response> updateSubscriptionStatus(int subscriptionId, String status) async {
    final token = await storage.read(key: 'token');
    
    final response = await http.put(
     Uri.parse('$baseUrl/subscriptions/$subscriptionId/status'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'status': status}),
    );
    
    return response;
  }
  Future<List<Subscription>> getPropositions() async {
  final token = await storage.read(key: 'token');
  final response = await http.get(
    Uri.parse('$baseUrl/subscriptions/user/propositions'),
    headers: {'Authorization': 'Bearer $token'},
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    if (data['success']) {
      return (data['data'] as List)
          .map((item) => Subscription.fromJson(item))
          .toList();
    }
  }
  throw Exception("Erreur lors de la récupération des propositions");
}

Future<List<Subscription>> getContrats() async {
  final token = await storage.read(key: 'token');
  final response = await http.get(
    Uri.parse('$baseUrl/subscriptions/user/contrats'),
    headers: {'Authorization': 'Bearer $token'},
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    if (data['success']) {
      return (data['data'] as List)
          .map((item) => Subscription.fromJson(item))
          .toList();
    }
  }
  throw Exception("Erreur lors de la récupération des contrats");
}


  Future<http.Response> uploadDocument(int subscriptionId, String filePath) async {
    final token = await storage.read(key: 'token');
    
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/subscriptions/$subscriptionId/upload-document'),
    );
    
    request.headers['Authorization'] = 'Bearer $token';
    request.files.add(await http.MultipartFile.fromPath(
      'document',
      filePath,
    ));
    
    var response = await http.Response.fromStream(await request.send());
    return response;
  }



  
}

