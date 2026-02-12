import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mobile_app_v2/core/constants/api_constants.dart';
import 'package:mobile_app_v2/core/dto/auth_response_dto.dart';
import 'package:mobile_app_v2/core/dto/login_request_dto.dart';
import 'package:mobile_app_v2/core/dto/register_request_dto.dart';
import 'package:mobile_app_v2/core/errors/exceptions.dart';
import 'package:mobile_app_v2/core/interfaces/auth_remote_datasource.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDatasource{
  final http.Client client;

  const AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<AuthResponseDto> register(RegisterRequestDto requestDto) async {
    try {
      // POST ${URL_BASE}/register
      final response = await client.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.registerEndpoint}'),
        headers: ApiConstants.headers,
        body: jsonEncode(requestDto.toJson()),
      );

      return _handleAuthResponse(response);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException('Error de conexión: ${e.toString()}');
    }
  }

  @override
  Future<AuthResponseDto> login(LoginRequestDto requestDto) async {
    try {
      // POST ${URL_BASE}/login
      final response = await client.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.loginEndpoint}'),
        headers: ApiConstants.headers,
        body: jsonEncode(requestDto.toJson()),
      );

      return _handleAuthResponse(response);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException('Error de conexión: ${e.toString()}');
    }
  }

  AuthResponseDto _handleAuthResponse(http.Response response) {
    final jsonResponse = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AuthResponseDto.fromJson(jsonResponse);
    } else if (response.statusCode == 422) {
      // Laravel validation errors
      final errors = jsonResponse['errors'] as Map<String, dynamic>?;
      if (errors != null) {
        final errorMessages = errors.values
            .expand((error) => error as List)
            .join(', ');
        throw ServerException(errorMessages);
      }
      throw ServerException(jsonResponse['message'] ?? 'Error de validación');
    } else if (response.statusCode == 401) {
      throw ServerException(
        jsonResponse['message'] ?? 'Credenciales inválidas'
      );
    } else if (response.statusCode == 409 || response.statusCode == 400) {
      // Como tu alert en Angular: 'El correo ya esta registrado'
      throw ServerException(
        jsonResponse['message'] ?? 'El correo ya está registrado'
      );
    } else {
      final errorMessage = jsonResponse['message'] ?? 
                        jsonResponse['error'] ?? 
                        'Error en la autenticación';
      throw ServerException(errorMessage);
    }
  }
}

