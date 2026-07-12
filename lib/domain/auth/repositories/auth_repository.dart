import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/app_user.dart';

/// Comunicação pura com o Supabase Auth e com a tabela `users`.
/// Nenhuma regra de negócio deve viver aqui — apenas leitura/escrita.
class AuthRepository {
  AuthRepository(this._client);

  final SupabaseClient _client;

  Stream<AuthState> get onAuthStateChange => _client.auth.onAuthStateChange;

  User? get currentSupabaseUser => _client.auth.currentUser;

  Future<AppUser> signInWithPassword({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
    final user = response.user;
    if (user == null) {
      throw const AuthException('Falha ao autenticar: credenciais inválidas.');
    }
    return fetchProfile(user.id);
  }

  Future<AppUser> fetchProfile(String userId) async {
    final row = await _client.from('users').select().eq('id', userId).single();
    return AppUser.fromMap(row);
  }

  Future<void> signOut() => _client.auth.signOut();
}
