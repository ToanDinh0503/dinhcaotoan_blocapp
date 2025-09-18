import 'package:equatable/equatable.dart';
import '../../../domain/entities/contact.dart';

abstract class ContactsEvent extends Equatable {
  const ContactsEvent();

  @override
  List<Object> get props => [];
}

class ContactsLoadRequested extends ContactsEvent {}

class ContactsRefreshRequested extends ContactsEvent {}

class ContactDeleteRequested extends ContactsEvent {
  final String contactId;

  const ContactDeleteRequested({required this.contactId});

  @override
  List<Object> get props => [contactId];
}

class ContactCreateRequested extends ContactsEvent {
  final Contact contact;

  const ContactCreateRequested({required this.contact});

  @override
  List<Object> get props => [contact];
}

class ContactUpdateRequested extends ContactsEvent {
  final Contact contact;

  const ContactUpdateRequested({required this.contact});

  @override
  List<Object> get props => [contact];
}
