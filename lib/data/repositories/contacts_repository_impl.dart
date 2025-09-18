import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/contact.dart';
import '../../domain/repositories/contacts_repository.dart';
import '../datasources/contacts_local_data_source.dart';
import '../models/contact_model.dart';

class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsLocalDataSource localDataSource;

  ContactsRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Contact>>> getContacts() async {
    try {
      final contacts = await localDataSource.getContacts();
      return Right(contacts);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Contact>> getContactById(String id) async {
    try {
      final contact = await localDataSource.getContactById(id);
      return Right(contact);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Contact>> createContact(Contact contact) async {
    try {
      // Convert entity to model for data source
      final contactModel = ContactModel(
        id: contact.id,
        name: contact.name,
        email: contact.email,
        phone: contact.phone,
        company: contact.company,
        avatarUrl: contact.avatarUrl,
      );
      final newContact = await localDataSource.createContact(contactModel);
      return Right(newContact);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Contact>> updateContact(Contact contact) async {
    try {
      final contactModel = ContactModel(
        id: contact.id,
        name: contact.name,
        email: contact.email,
        phone: contact.phone,
        company: contact.company,
        avatarUrl: contact.avatarUrl,
      );
      final updatedContact = await localDataSource.updateContact(contactModel);
      return Right(updatedContact);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteContact(String id) async {
    try {
      await localDataSource.deleteContact(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
