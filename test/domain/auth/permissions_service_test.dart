import 'package:flutter_test/flutter_test.dart';
import 'package:solus_net/domain/auth/models/user_role.dart';
import 'package:solus_net/domain/auth/services/permissions_service.dart';

void main() {
  group('PermissionsService', () {
    test('only admin can view the dashboard', () {
      expect(PermissionsService.canViewDashboard(UserRole.admin), isTrue);
      expect(PermissionsService.canViewDashboard(UserRole.vendedor), isFalse);
      expect(PermissionsService.canViewDashboard(UserRole.instalador), isFalse);
    });

    test('admin and vendedor can manage proposals', () {
      expect(PermissionsService.canManageProposals(UserRole.admin), isTrue);
      expect(PermissionsService.canManageProposals(UserRole.vendedor), isTrue);
      expect(PermissionsService.canManageProposals(UserRole.instalador), isFalse);
    });

    test('admin and instalador can manage installations', () {
      expect(PermissionsService.canManageInstallations(UserRole.admin), isTrue);
      expect(PermissionsService.canManageInstallations(UserRole.instalador), isTrue);
      expect(PermissionsService.canManageInstallations(UserRole.vendedor), isFalse);
    });
  });
}
