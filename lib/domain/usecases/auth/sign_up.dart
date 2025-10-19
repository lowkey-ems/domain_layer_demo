import 'package:dartz/dartz.dart';
import '../../failures/failure.dart';
import '../../entities/user_entity.dart';
import '../../repositories/auth_repository.dart';
import '../../enums/user_role.dart';

class SignUp {
  final AuthRepository repository;
  SignUp(this.repository);

  /// Returns the created UserEntity or Failure.
  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
    required UserRole role,
    String? name,
    String? phone,
  }) {
    return repository.signUp(
      email: email,
      password: password,
      role: role,
      name: name,
      phone: phone,
    );
  }
}