import 'package:dartz/dartz.dart';
import 'package:mobile_app_v2/core/dto/login_request_dto.dart';
import 'package:mobile_app_v2/core/dto/register_request_dto.dart';
import 'package:mobile_app_v2/core/errors/exceptions.dart';
import 'package:mobile_app_v2/core/errors/failures.dart';
import 'package:mobile_app_v2/core/interfaces/auth_remote_datasource.dart';
import 'package:mobile_app_v2/core/interfaces/auth_repository.dart';
import 'package:mobile_app_v2/core/models/user_model.dart';
import 'package:mobile_app_v2/core/services/token_storage_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDataSource;
  final TokenStorageService tokenStorage;

  const AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  @override
  Future<Either<Failure, UserModel>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final requestDto = RegisterRequestDto(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      final responseDto = await remoteDataSource.register(requestDto);
      final userModel = UserModel.fromDto(responseDto.user);

      await tokenStorage.saveToken(responseDto.token);

      return Right(userModel);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Error inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final requestDto = LoginRequestDto(email: email, password: password);

      final responseDto = await remoteDataSource.login(requestDto);
      final userModel = UserModel.fromDto(responseDto.user);

      await tokenStorage.saveToken(responseDto.token);

      return Right(userModel);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Error inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await tokenStorage.clearToken();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Error al cerrar sesión'));
    }
  }
}
