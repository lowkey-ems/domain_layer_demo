import 'package:dartz/dartz.dart';
import '../../failures/failure.dart';
import '../../entities/profile_entity.dart';
import '../../repositories/profile_repository.dart';

class SaveProfile {
  final ProfileRepository repository;
  SaveProfile(this.repository);

  Future<Either<Failure, ProfileEntity>> call({required ProfileEntity profile}) {
    return repository.saveProfile(profile: profile);
  }
}