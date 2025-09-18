import '../../domain/entities/contact.dart';

class ContactModel extends Contact {
  const ContactModel({
    required super.id,
    required super.name,
    required super.email,
    super.phone,
    super.company,
    super.avatarUrl,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      company: json['company'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'company': company,
      'avatarUrl': avatarUrl,
    };
  }

  ContactModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? company,
    String? avatarUrl,
  }) {
    return ContactModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      company: company ?? this.company,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }

  // Mock contacts for testing
  static const List<ContactModel> mockContacts = [
    ContactModel(
      id: '1',
      name: 'Alice Johnson',
      email: 'alice@example.com',
      phone: '+1 (555) 123-4567',
      company: 'Tech Corp',
      avatarUrl: 'https://via.placeholder.com/150/FF6B6B/FFFFFF?text=AJ',
    ),
    ContactModel(
      id: '2',
      name: 'Bob Smith',
      email: 'bob@example.com',
      phone: '+1 (555) 234-5678',
      company: 'Design Studio',
      avatarUrl: 'https://via.placeholder.com/150/4ECDC4/FFFFFF?text=BS',
    ),
    ContactModel(
      id: '3',
      name: 'Carol Williams',
      email: 'carol@example.com',
      phone: '+1 (555) 345-6789',
      company: 'Marketing Agency',
      avatarUrl: 'https://via.placeholder.com/150/45B7D1/FFFFFF?text=CW',
    ),
    ContactModel(
      id: '4',
      name: 'David Brown',
      email: 'david@example.com',
      phone: '+1 (555) 456-7890',
      company: 'Startup Inc',
      avatarUrl: 'https://via.placeholder.com/150/96CEB4/FFFFFF?text=DB',
    ),
    ContactModel(
      id: '5',
      name: 'Emma Davis',
      email: 'emma@example.com',
      phone: '+1 (555) 567-8901',
      company: 'Finance Group',
      avatarUrl: 'https://via.placeholder.com/150/FFEAA7/FFFFFF?text=ED',
    ),
  ];
}
