class User {
  String id;
  String name;
  String email;
  bool isActive;
  DateTime createdAt;

  User({required this.id, required this.name, required this.email, required this.isActive, required this.createdAt});

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['_id'],
    name: json['name'],
    email: json['email'],
    isActive: json['is_active'] ?? true,
    createdAt: DateTime.parse(json['created_at']),
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'is_active': isActive,
  };
}
