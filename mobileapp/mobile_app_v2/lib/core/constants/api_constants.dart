class ApiConstants {
  static const String baseUrl = 'http://127.0.0.1:8000/api';
  static const String loginEndpoint = '/login';
  static const String registerEndpoint = '/register';
  static const String logoutEndpoint = '';

  static const Map<String, String> headers ={
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
