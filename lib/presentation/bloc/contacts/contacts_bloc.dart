import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/usecases/usecase.dart';
import '../../../domain/usecases/get_contacts.dart';
import '../../../domain/usecases/delete_contact.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final GetContacts getContacts;
  final DeleteContact deleteContact;

  ContactsBloc({
    required this.getContacts,
    required this.deleteContact,
  }) : super(ContactsInitial()) {
    on<ContactsLoadRequested>(_onContactsLoadRequested);
    on<ContactsRefreshRequested>(_onContactsRefreshRequested);
    on<ContactDeleteRequested>(_onContactDeleteRequested);
  }

  Future<void> _onContactsLoadRequested(
    ContactsLoadRequested event,
    Emitter<ContactsState> emit,
  ) async {
    emit(ContactsLoading());
    await _loadContacts(emit);
  }

  Future<void> _onContactsRefreshRequested(
    ContactsRefreshRequested event,
    Emitter<ContactsState> emit,
  ) async {
    await _loadContacts(emit);
  }

  Future<void> _onContactDeleteRequested(
    ContactDeleteRequested event,
    Emitter<ContactsState> emit,
  ) async {
    final currentState = state;
    if (currentState is ContactsLoaded) {
      emit(ContactsLoading());

      final result = await deleteContact(DeleteContactParams(id: event.contactId));

      result.fold(
        (failure) => emit(const ContactsError(message: 'Failed to delete contact')),
        (_) async {
          // Reload contacts after successful deletion
          await _loadContacts(emit, successMessage: 'Contact deleted successfully');
        },
      );
    }
  }

  Future<void> _loadContacts(Emitter<ContactsState> emit, {String? successMessage}) async {
    final result = await getContacts(const NoParams());

    result.fold(
      (failure) => emit(const ContactsError(message: 'Failed to load contacts')),
      (contacts) {
        if (successMessage != null) {
          emit(ContactOperationSuccess(message: successMessage, contacts: contacts));
        } else {
          emit(ContactsLoaded(contacts: contacts));
        }
      },
    );
  }
}
