import 'package:mobile_app_v2/core/models/user_data_dto.dart';

class UserModel {
  final int id;
  final String name;
  final String email;
  final String role;
  final int? viviendaId;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.viviendaId,
  });

  factory UserModel.fromDto(UserDataDto dto) {
    return UserModel(
      id: dto.id,
      name: dto.name,
      email: dto.email,
      role: dto.role,
      viviendaId: dto.viviendaId,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? 'user',
      viviendaId: json['vivienda_id'] != null
          ? (json['vivienda_id'] is int
              ? json['vivienda_id']
              : int.tryParse(json['vivienda_id'].toString()))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'vivienda_id': viviendaId,
    };
  }

  bool get isAdmin => role == 'admin';
  bool get isUser => role == 'user';

  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    int? viviendaId,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      viviendaId: viviendaId ?? this.viviendaId,
    );
  }
}