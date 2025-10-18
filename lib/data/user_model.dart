class UserModel {
  final int? id;
  final String name;
  final String email;
  final String phone;

  UserModel({this.id, required this.name, required this.email, required this.phone});

  factory UserModel.fromMap(Map<String, dynamic> json) => UserModel(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    phone: json['phone'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
  };
}
