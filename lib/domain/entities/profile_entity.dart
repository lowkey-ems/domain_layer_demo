import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String userId;
  final String? displayName;
  final String? bio;
  final String? phone;
  final String? photoUrl;
  final Map<String, dynamic>? preferences; // e.g. budget, moveInDate, neighborhoods

  const ProfileEntity({
    required this.userId,
    this.displayName,
    this.bio,
    this.phone,
    this.photoUrl,
    this.preferences,
  });

  @override
  List<Object?> get props => [userId, displayName, bio, phone, photoUrl, preferences];

  ProfileEntity copyWith({
    String? displayName,
    String? bio,
    String? phone,
    String? photoUrl,
    Map<String, dynamic>? preferences,
  }) {
    return ProfileEntity(
      userId: userId,
      displayName: displayName ?? this.displayName,
      bio: bio ?? this.bio,
      phone: phone ?? this.phone,
      photoUrl: photoUrl ?? this.photoUrl,
      preferences: preferences ?? this.preferences,
    );
  }
}