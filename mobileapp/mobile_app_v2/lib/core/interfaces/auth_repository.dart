
import 'package:dartz/dartz.dart';
import 'package:mobile_app_v2/core/errors/failures.dart';
import 'package:mobile_app_v2/core/models/user_model.dart';

abstract class AuthRepository {

  Future<Either<Failure,UserModel>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  });

  Future<Either<Failure,UserModel>> login({
    required String email,
    required String password,
  });


  Future<Either<Failure, void>> logout();
}