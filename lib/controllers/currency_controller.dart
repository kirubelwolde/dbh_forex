import 'package:get/get.dart';
import '../data/models/currency_rate.dart';

import '../data/respositories/currency_repository.dart';

class CurrencyController extends GetxController {
  final CurrencyRepository _repository = CurrencyRepository();
  
  var isLoading = false.obs;
  var currencyRates = <CurrencyRate>[].obs;
  var popularRates = <CurrencyRate>[].obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    fetchCurrencyRates();
    super.onInit();
  }

  Future<void> fetchCurrencyRates() async {
    try {
      isLoading(true);
      errorMessage('');
      
      final rates = await _repository.getCurrencyRates();
      final popular = await _repository.getPopularCurrencyRates();
      
      currencyRates.assignAll(rates);
      popularRates.assignAll(popular);
    } catch (e) {
      errorMessage(e.toString());
      Get.snackbar(
        'Error',
        'Failed to fetch currency rates',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }

  CurrencyRate? getRateByCode(String code) {
    return currencyRates.firstWhereOrNull((rate) => rate.code == code);
  }

  double convertCurrency(double amount, String fromCurrency, String toCurrency, bool isBuying) {
    final fromRate = getRateByCode(fromCurrency);
    final toRate = getRateByCode(toCurrency);
    
    if (fromRate == null || toRate == null) return 0.0;
    
    if (fromCurrency == 'ETB') {
      // Converting from ETB to foreign currency (buying foreign)
      return amount / (isBuying ? toRate.buyRate : toRate.sellRate);
    } else if (toCurrency == 'ETB') {
      // Converting from foreign currency to ETB (selling foreign)
      return amount * (isBuying ? fromRate.buyRate : fromRate.sellRate);
    } else {
      // Cross currency conversion (through ETB)
      final amountInETB = amount * (isBuying ? fromRate.buyRate : fromRate.sellRate);
      return amountInETB / (isBuying ? toRate.buyRate : toRate.sellRate);
    }
  }
}