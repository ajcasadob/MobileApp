import 'package:shared_preferences/shared_preferences.dart';

class TokenStorageService {
  static const String _tokenKey = 'token'; 

  final SharedPreferences _prefs;

  const TokenStorageService(this._prefs);

  
  Future<void> saveToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  
  String? getToken() => _prefs.getString(_tokenKey);

  bool get hasToken => getToken() != null;

  
  Future<void> clearToken() async {
    await _prefs.remove(_tokenKey);
  }
}