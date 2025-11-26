import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_theme.dart';
import '../../controllers/currency_controller.dart';
import '../rates/rates_screen.dart';
import '../calculator/calculator_screen.dart';
import '../about/about_screen.dart';
import '../widgets/currency_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyController = Get.find<CurrencyController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('DbhForex'),
        backgroundColor: AppTheme.primaryColor,
        elevation: 0,
      ),
      body: Obx(() {
        if (currencyController.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: AppTheme.secondaryColor),
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to DbhForex',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Get the best exchange rates for your currency conversions',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              // Quick Actions
              Text(
                'Quick Actions',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildActionCard(
                    context,
                    'Exchange Rates',
                    Icons.show_chart,
                    () => Get.to(() => RatesScreen()),
                  ),
                  _buildActionCard(
                    context,
                    'Forex Calculator',
                    Icons.calculate,
                    () => Get.to(() => CalculatorScreen()),
                  ),
                  _buildActionCard(
                    context,
                    'About Us',
                    Icons.info,
                    () => Get.to(() => AboutScreen()),
                  ),
                  _buildActionCard(
                    context,
                    'Refresh Rates',
                    Icons.refresh,
                    currencyController.fetchCurrencyRates,
                  ),
                ],
              ),
              SizedBox(height: 24),

              // Popular Rates
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular Rates',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  TextButton(
                    onPressed: () => Get.to(() => RatesScreen()),
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.secondaryColor,
                    ),
                    child: Text('View All'),
                  ),
                ],
              ),
              SizedBox(height: 16),
              ...currencyController.popularRates.map(
                (rate) => CurrencyCard(rate: rate),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 32,
                color: AppTheme.secondaryColor,
              ),
              SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}