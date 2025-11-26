class CurrencyRate {
  final String currency;
  final String code;
  final double buyRate;
  final double sellRate;
  final DateTime lastUpdated;

  CurrencyRate({
    required this.currency,
    required this.code,
    required this.buyRate,
    required this.sellRate,
    required this.lastUpdated,
  });

  factory CurrencyRate.fromJson(Map<String, dynamic> json) {
    return CurrencyRate(
      currency: json['currency'] ?? '',
      code: json['code'] ?? '',
      buyRate: double.tryParse(json['buy_rate']?.toString() ?? '0') ?? 0.0,
      sellRate: double.tryParse(json['sell_rate']?.toString() ?? '0') ?? 0.0,
      lastUpdated: DateTime.parse(json['last_updated'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currency': currency,
      'code': code,
      'buy_rate': buyRate,
      'sell_rate': sellRate,
      'last_updated': lastUpdated.toIso8601String(),
    };
  }
}