import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../failures/failure.dart';
import '../enums/user_role.dart';

abstract class AuthRepository {
  /// Sign up using email & password. Implementation will use Firebase Auth.
  Future<Either<Failure, UserEntity>> signUp({
    required String email,
    required String password,
    required UserRole role,
    String? name,
    String? phone,
  });

  /// Sign in with email & password.
  Future<Either<Failure, UserEntity>> signIn({
    required String email,
    required String password,
  });

  /// Sign out current user.
  Future<Either<Failure, void>> signOut();

  /// Returns currently signed in user or null.
  Future<Either<Failure, UserEntity?>> getCurrentUser();

  /// Returns true if there is an active authenticated session.
  Future<Either<Failure, bool>> isSignedIn();

  /// Triggers Firebase email verification for current user.
  Future<Either<Failure, void>> sendEmailVerification();

  /// Send password reset email.
  Future<Either<Failure, void>> sendPasswordReset({required String email});
}