import '../models/contact_model.dart';

abstract class ContactsLocalDataSource {
  Future<List<ContactModel>> getContacts();
  Future<ContactModel> getContactById(String id);
  Future<ContactModel> createContact(ContactModel contact);
  Future<ContactModel> updateContact(ContactModel contact);
  Future<void> deleteContact(String id);
}

class ContactsLocalDataSourceImpl implements ContactsLocalDataSource {
  // In-memory storage for demo purposes
  final List<ContactModel> _contacts = List.from(ContactModel.mockContacts);

  @override
  Future<List<ContactModel>> getContacts() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_contacts);
  }

  @override
  Future<ContactModel> getContactById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final contact = _contacts.firstWhere(
      (contact) => contact.id == id,
      orElse: () => throw Exception('Contact not found'),
    );
    return contact;
  }

  @override
  Future<ContactModel> createContact(ContactModel contact) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final newContact = contact.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
    );
    _contacts.add(newContact);
    return newContact;
  }

  @override
  Future<ContactModel> updateContact(ContactModel contact) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _contacts.indexWhere((c) => c.id == contact.id);
    if (index == -1) {
      throw Exception('Contact not found');
    }
    _contacts[index] = contact;
    return contact;
  }

  @override
  Future<void> deleteContact(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _contacts.removeWhere((contact) => contact.id == id);
  }
}
