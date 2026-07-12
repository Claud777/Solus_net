import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:solus_net/domain/auth/controllers/auth_controller.dart';
import 'package:solus_net/domain/auth/models/app_user.dart';
import 'package:solus_net/domain/auth/models/user_role.dart';
import 'package:solus_net/domain/auth/repositories/auth_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository authRepository;
  late ProviderContainer container;

  const fakeUser = AppUser(
    id: 'user-1',
    tenantId: 'tenant-1',
    email: 'vendedor@integradora.com',
    name: 'Vendedor Teste',
    role: UserRole.vendedor,
  );

  setUp(() {
    authRepository = MockAuthRepository();
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(authRepository),
      ],
    );
  });

  tearDown(() => container.dispose());

  test('starts logged out when there is no active Supabase session', () async {
    when(() => authRepository.currentSupabaseUser).thenReturn(null);

    final result = await container.read(authControllerProvider.future);

    expect(result, isNull);
  });

  test('signIn stores the authenticated AppUser on success', () async {
    when(() => authRepository.currentSupabaseUser).thenReturn(null);
    when(() => authRepository.signInWithPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        )).thenAnswer((_) async => fakeUser);

    await container.read(authControllerProvider.future);
    await container
        .read(authControllerProvider.notifier)
        .signIn(email: fakeUser.email, password: 'senha-123');

    final state = container.read(authControllerProvider);
    expect(state.value, fakeUser);
  });

  test('signIn keeps state as error when credentials are invalid', () async {
    when(() => authRepository.currentSupabaseUser).thenReturn(null);
    when(() => authRepository.signInWithPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        )).thenThrow(const AuthException('Credenciais inválidas'));

    await container.read(authControllerProvider.future);
    await container
        .read(authControllerProvider.notifier)
        .signIn(email: fakeUser.email, password: 'senha-errada');

    final state = container.read(authControllerProvider);
    expect(state.hasError, isTrue);
  });
}
