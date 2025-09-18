import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/contact.dart';
import '../repositories/contacts_repository.dart';

class GetContacts implements UseCase<List<Contact>, NoParams> {
  final ContactsRepository repository;

  GetContacts(this.repository);

  @override
  Future<Either<Failure, List<Contact>>> call(NoParams params) async {
    return await repository.getContacts();
  }
}
