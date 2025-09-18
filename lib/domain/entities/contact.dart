import 'package:equatable/equatable.dart';

class Contact extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? company;
  final String? avatarUrl;

  const Contact({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.company,
    this.avatarUrl,
  });

  @override
  List<Object?> get props => [id, name, email, phone, company, avatarUrl];
}
