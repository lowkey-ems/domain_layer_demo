import 'package:dartz/dartz.dart';
import '../../failures/failure.dart';
import '../../entities/profile_entity.dart';
import '../../repositories/profile_repository.dart';

class GetProfile {
  final ProfileRepository repository;
  GetProfile(this.repository);

  Future<Either<Failure, ProfileEntity>> call({required String userId}) {
    return repository.getProfile(userId: userId);
  }
}