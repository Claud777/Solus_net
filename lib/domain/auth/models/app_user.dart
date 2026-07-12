import 'user_role.dart';

/// Usuário autenticado do Solus_net, já vinculado ao seu tenant (SOLUS.md #5).
class AppUser {
  const AppUser({
    required this.id,
    required this.tenantId,
    required this.email,
    required this.name,
    required this.role,
  });

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      id: map['id'] as String,
      tenantId: map['tenant_id'] as String,
      email: map['email'] as String,
      name: map['name'] as String,
      role: UserRole.fromString(map['role'] as String),
    );
  }

  final String id;
  final String tenantId;
  final String email;
  final String name;
  final UserRole role;
}
