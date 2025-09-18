import 'package:equatable/equatable.dart';
import '../../../domain/entities/contact.dart';

abstract class ContactsState extends Equatable {
  const ContactsState();

  @override
  List<Object> get props => [];
}

class ContactsInitial extends ContactsState {}

class ContactsLoading extends ContactsState {}

class ContactsLoaded extends ContactsState {
  final List<Contact> contacts;

  const ContactsLoaded({required this.contacts});

  @override
  List<Object> get props => [contacts];
}

class ContactsError extends ContactsState {
  final String message;

  const ContactsError({required this.message});

  @override
  List<Object> get props => [message];
}

class ContactOperationSuccess extends ContactsState {
  final String message;
  final List<Contact> contacts;

  const ContactOperationSuccess({
    required this.message,
    required this.contacts,
  });

  @override
  List<Object> get props => [message, contacts];
}
