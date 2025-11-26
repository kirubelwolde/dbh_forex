import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import '../../core/constants.dart';
import '../models/currency_rate.dart';

class ApiService extends GetxService {
  static ApiService get to => Get.find();

  Future<List<CurrencyRate>> fetchCurrencyRates() async {
    try {
      // Compose the full URL from base + endpoint safely using Uri.resolve.
      // This handles trailing slashes correctly and keeps constants clear.
      final baseUri = Uri.parse(AppConstants.apiBaseUrl);
      final endpointUri = baseUri.resolve(AppConstants.currencyRatesEndpoint);

      // Try the composed endpoint first; if that fails, try the base URL
      // directly as a fallback. This helps when the constant already
      // points to the full resource.
      Uri triedUri = endpointUri;
      print('ApiService: requesting currency rates from $endpointUri');
      var response = await http.get(endpointUri, headers: {'Content-Type': 'application/json'});

      if (response.statusCode != 200) {
        // Log the non-200 and response body for diagnostics
        print('ApiService: endpoint request failed: ${response.statusCode} ${response.body}');
        // Fallback to base URL
        triedUri = baseUri;
        print('ApiService: trying fallback URL $baseUri');
        response = await http.get(baseUri, headers: {'Content-Type': 'application/json'});
      }

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data is Map && data.containsKey('data')) {
          final List<dynamic> ratesData = data['data'];
          return ratesData.map((json) => CurrencyRate.fromJson(json)).toList();
        } else if (data is List) {
          return data.map((json) => CurrencyRate.fromJson(json)).toList();
        } else {
          throw Exception('Invalid API response format');
        }
      } else {
        // Provide a richer error message including the URL tried and body
        throw Exception('Failed to load currency rates from $triedUri: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      // Re-throw with context so callers can log/display it
      print('ApiService error: $e');
      throw Exception('Failed to fetch data: $e');
    }
  }
}