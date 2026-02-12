class UserDataDto {
  final int id;
  final String name;
  final String email;
  final String role;
  final int? viviendaId;

  const UserDataDto({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.viviendaId,
  });

  factory UserDataDto.fromJson(Map<String, dynamic> json) {
    return UserDataDto(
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
}
