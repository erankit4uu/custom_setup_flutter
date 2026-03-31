import 'package:equatable/equatable.dart';

enum UserRole { buyer, business }

class UserEntity extends Equatable {
  final String id;
  final String email;
  final UserRole role;
  final String name;

  const UserEntity({
    required this.id,
    required this.email,
    required this.role,
    required this.name
  });

  @override
  List<Object?> get props => [id, email, role, name];
}