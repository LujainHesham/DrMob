class UserProfile {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String dateOfBirth;
  final String gender;
  final String profileImage;

  UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    this.phone = '',
    this.dateOfBirth = '',
    this.gender = '',
    this.profileImage = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'profileImage': profileImage,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      dateOfBirth: map['dateOfBirth'] ?? '',
      gender: map['gender'] ?? '',
      profileImage: map['profileImage'] ?? '',
    );
  }
}
