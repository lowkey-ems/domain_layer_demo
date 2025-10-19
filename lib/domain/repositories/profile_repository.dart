import 'package:dartz/dartz.dart';
import '../entities/profile_entity.dart';
import '../failures/failure.dart';

abstract class ProfileRepository {
  /// Fetch profile by userId.
  Future<Either<Failure, ProfileEntity>> getProfile({required String userId});

  /// Create or update profile.
  Future<Either<Failure, ProfileEntity>> saveProfile({required ProfileEntity profile});
}