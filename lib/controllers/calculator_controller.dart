
import 'package:get/get.dart';
import 'currency_controller.dart';

class CalculatorController extends GetxController {
	var amount = 0.0.obs;
	var isBuying = true.obs;
	var fromCurrency = 'ETB'.obs;
	var toCurrency = 'USD'.obs;
	var convertedAmount = 0.0.obs;

	@override
	void onInit() {
		super.onInit();
		// If CurrencyController is already available, try to set sensible defaults
		if (Get.isRegistered<CurrencyController>()) {
			final currencyCtrl = Get.find<CurrencyController>();
			if (currencyCtrl.currencyRates.isNotEmpty) {
				fromCurrency.value = currencyCtrl.currencyRates.first.code;
				toCurrency.value = currencyCtrl.currencyRates.length > 1
						? currencyCtrl.currencyRates[1].code
						: (currencyCtrl.currencyRates.first.code == 'ETB' ? 'USD' : 'ETB');
			}
		}
	}

	void setAmount(double value) {
		amount.value = value;
		_recalculate();
	}

	void toggleTransactionType() {
		isBuying.value = !isBuying.value;
		_recalculate();
	}

	void setFromCurrency(String code) {
		fromCurrency.value = code;
		_recalculate();
	}

	void setToCurrency(String code) {
		toCurrency.value = code;
		_recalculate();
	}

	void swapCurrencies() {
		final tmp = fromCurrency.value;
		fromCurrency.value = toCurrency.value;
		toCurrency.value = tmp;
		_recalculate();
	}

	void _recalculate() {
		if (!Get.isRegistered<CurrencyController>()) return;
		final currencyCtrl = Get.find<CurrencyController>();
		convertedAmount.value = currencyCtrl.convertCurrency(
			amount.value,
			fromCurrency.value,
			toCurrency.value,
			isBuying.value,
		);
	}
}
