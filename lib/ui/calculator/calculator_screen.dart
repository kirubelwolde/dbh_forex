import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_theme.dart';
import '../../controllers/calculator_controller.dart';
import '../../controllers/currency_controller.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final calculatorController = Get.find<CalculatorController>();
    final currencyController = Get.find<CurrencyController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Forex Calculator'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Obx(() {
        if (currencyController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Amount'),
              const SizedBox(height: 8),
              TextField(
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final amount = double.tryParse(value) ?? 0.0;
                  calculatorController.setAmount(amount);
                },
                decoration: const InputDecoration(
                  hintText: 'Enter amount',
                  prefixIcon: Icon(Icons.attach_money),
                ),
              ),
              const SizedBox(height: 24),

              const Text('Transaction Type'),
              const SizedBox(height: 8),
              // Only rebuild this Row when isBuying changes
              Obx(() => Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: calculatorController.toggleTransactionType,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: calculatorController.isBuying.value
                                ? AppTheme.secondaryColor
                                : Colors.grey,
                          ),
                          child: const Text('Buying'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: calculatorController.toggleTransactionType,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: !calculatorController.isBuying.value
                                ? AppTheme.secondaryColor
                                : Colors.grey,
                          ),
                          child: const Text('Selling'),
                        ),
                      ),
                    ],
                  )),
              const SizedBox(height: 24),

              const Text('From Currency'),
              const SizedBox(height: 8),
              // Rebuild dropdown when currency rates or selection changes
              Obx(() => DropdownButtonFormField<String>(
                    value: calculatorController.fromCurrency.value,
                    onChanged: (value) {
                      if (value != null) {
                        calculatorController.setFromCurrency(value);
                      }
                    },
                    items: currencyController.currencyRates
                        .map((rate) => DropdownMenuItem(
                              value: rate.code,
                              child: Text(rate.code),
                            ))
                        .toList(),
                    decoration:
                        const InputDecoration(prefixIcon: Icon(Icons.currency_exchange)),
                  )),
              const SizedBox(height: 24),

              const Text('To Currency'),
              const SizedBox(height: 8),
              Obx(() => DropdownButtonFormField<String>(
                    value: calculatorController.toCurrency.value,
                    onChanged: (value) {
                      if (value != null) {
                        calculatorController.setToCurrency(value);
                      }
                    },
                    items: currencyController.currencyRates
                        .map((rate) => DropdownMenuItem(
                              value: rate.code,
                              child: Text(rate.code),
                            ))
                        .toList(),
                    decoration:
                        const InputDecoration(prefixIcon: Icon(Icons.currency_exchange)),
                  )),
              const SizedBox(height: 24),

              Center(
                child: ElevatedButton.icon(
                  onPressed: calculatorController.swapCurrencies,
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('Swap Currencies'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.secondaryColor,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Result - only rebuild the converted amount text when it changes
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Converted Amount',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Obx(() => Text(
                          '${calculatorController.convertedAmount.value.toStringAsFixed(2)} ${calculatorController.toCurrency.value}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        )),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}