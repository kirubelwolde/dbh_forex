class AppConstants {
  static const String appName = 'DbhForex';
  // API base should be the API root; endpoints are appended via Uri.resolve
  static const String apiBaseUrl = 'https://dbh.ethioseek.com/api';
  static const String currencyRatesEndpoint = '/currencyrates';
  
  static const List<String> popularCurrencies = [
    'USD', 'EUR', 'GBP', 'ETB', 'AED', 'SAR'
  ];
}