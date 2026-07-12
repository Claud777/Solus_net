import '../models/user_role.dart';

/// Regras de RBAC (SOLUS.md #2): quem pode fazer o quê.
class PermissionsService {
  PermissionsService._();

  /// Admin/Dono: acesso total, inclusive dashboard analítico (Fase 5).
  static bool canViewDashboard(UserRole role) => role == UserRole.admin;

  /// Vendedor e Admin cadastram clientes e geram propostas.
  static bool canManageProposals(UserRole role) =>
      role == UserRole.admin || role == UserRole.vendedor;

  /// Instalador e Admin acompanham/atualizam o status da instalação.
  static bool canManageInstallations(UserRole role) =>
      role == UserRole.admin || role == UserRole.instalador;
}
