import 'package:equatable/equatable.dart';
import '../enums/user_role.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final UserRole role;
  final String? name;
  final String? phone;
  final String? photoUrl;
  final bool isEmailVerified;

  const UserEntity({
    required this.id,
    required this.email,
    required this.role,
    this.name,
    this.phone,
    this.photoUrl,
    this.isEmailVerified = false,
  });

  @override
  List<Object?> get props => [id, email, role, name, phone, photoUrl, isEmailVerified];

  UserEntity copyWith({
    String? id,
    String? email,
    UserRole? role,
    String? name,
    String? phone,
    String? photoUrl,
    bool? isEmailVerified,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      role: role ?? this.role,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      photoUrl: photoUrl ?? this.photoUrl,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    );
  }
}