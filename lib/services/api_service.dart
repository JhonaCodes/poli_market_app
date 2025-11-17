class ApiConfig {
  // URL de la API PoliMarket
  static const String baseUrl = 'https://api-poligran.estandar.co/v1';

  static const Duration timeout = Duration(seconds: 30);

  static Map<String, String> get headers => {
    'Content-Type': 'application/json; charset=UTF-8',
  };
}
