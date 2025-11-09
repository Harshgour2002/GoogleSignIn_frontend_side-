class UserModel {
  final String token;
  final int userId;
  final String email;
  final String name;
  final String picture;

  UserModel({
    required this.token,
    required this.userId,
    required this.email,
    required this.name,
    required this.picture,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      token: json['token'] ?? '',
      userId: json['userId'] ?? 0,
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      picture: json['picture'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'userId': userId,
      'email': email,
      'name': name,
      'picture': picture,
    };
  }
}