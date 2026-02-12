import 'package:mobile_app_v2/core/dto/auth_response_dto.dart';
import 'package:mobile_app_v2/core/dto/login_request_dto.dart';
import 'package:mobile_app_v2/core/dto/register_request_dto.dart';

abstract class AuthRemoteDatasource {
  Future<AuthResponseDto> register(RegisterRequestDto requestDto);
  Future<AuthResponseDto> login (LoginRequestDto requestDto);
}