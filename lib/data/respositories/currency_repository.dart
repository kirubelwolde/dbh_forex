import 'package:get/get.dart';
import '../../core/constants.dart';
import '../services/api_service.dart';
import '../models/currency_rate.dart';

class CurrencyRepository {
  ApiService get _apiService => Get.find<ApiService>();

  Future<List<CurrencyRate>> getCurrencyRates() async {
    return await _apiService.fetchCurrencyRates();
  }

  Future<List<CurrencyRate>> getPopularCurrencyRates() async {
    final allRates = await getCurrencyRates();
    return allRates.where((rate) => 
      AppConstants.popularCurrencies.contains(rate.code)
    ).toList();
  }
}