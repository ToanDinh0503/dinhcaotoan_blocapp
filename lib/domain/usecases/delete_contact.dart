import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../repositories/contacts_repository.dart';

class DeleteContact implements UseCase<void, DeleteContactParams> {
  final ContactsRepository repository;

  DeleteContact(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteContactParams params) async {
    return await repository.deleteContact(params.id);
  }
}

class DeleteContactParams extends Equatable {
  final String id;

  const DeleteContactParams({required this.id});

  @override
  List<Object> get props => [id];
}
