import 'package:dartz/dartz.dart';
import '../../failures/failure.dart';
import '../../repositories/auth_repository.dart';

class SendEmailVerification {
  final AuthRepository repository;
  SendEmailVerification(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.sendEmailVerification();
  }
}