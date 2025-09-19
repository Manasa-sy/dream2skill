// File Path: lib/models/user_profile.dart
class UserProfile {
  final String fullName;
  final String email;
  final List<String> interests;

  UserProfile({
    required this.fullName,
    required this.email,
    required this.interests,
  });

  UserProfile copyWith({
    String? fullName,
    String? email,
    List<String>? interests,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      interests: interests ?? this.interests,
    );
  }
}
