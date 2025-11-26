import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../../core/app_theme.dart';
import '../home/home_screen.dart';
import '../../controllers/currency_controller.dart';  
// CalculatorController is registered via AppBindings; no direct import required here


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    initializeApp();
  }

  Future<void> initializeApp() async {
    // Initialize controllers

    // Controllers are registered in AppBindings; we only fetch the CurrencyController

    // Wait for initial data loading
    await Get.find<CurrencyController>().fetchCurrencyRates();

    // Navigate to home screen
    Get.offAll(() => HomeScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo/Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.currency_exchange,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            // App Name
            Text(
              'DbhForex',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Bureau de Change',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.secondaryColor,
              ),
            ),
            const SizedBox(height: 50),
            // Loading Indicator
            SpinKitFadingCircle(
              color: AppTheme.secondaryColor,
              size: 40.0,
            ),
          ],
        ),
      ),
    );
  }
}