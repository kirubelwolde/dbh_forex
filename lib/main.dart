import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/app_theme.dart';
import 'ui/splash/splash_screen.dart';
import 'data/services/api_service.dart';
import 'controllers/currency_controller.dart';
import 'controllers/calculator_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Dbh Forex',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialBinding: AppBindings(),
      home: const SplashScreen(),
    );
  }
}

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiService(), permanent: true);
    // Register controllers once at app start to avoid repeated puts from screens
    Get.put(CurrencyController(), permanent: true);
    Get.put(CalculatorController(), permanent: true);
  }
}

