/// Papéis de RBAC do Solus_net (SOLUS.md #2).
enum UserRole {
  admin,
  vendedor,
  instalador;

  static UserRole fromString(String value) {
    return UserRole.values.firstWhere(
      (role) => role.name == value,
      orElse: () => throw ArgumentError('Papel de usuário desconhecido: $value'),
    );
  }
}
