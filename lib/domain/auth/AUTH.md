# Domínio: auth

Autenticação e autorização multi-tenant (SOLUS.md #1, #2, #5).

## Regras de negócio

- Todo usuário pertence a exatamente um `tenant_id` (a integradora empregadora). Não existe usuário "sem tenant".
- RBAC com 3 papéis fixos: `admin` (Dono da integradora), `vendedor`, `instalador`. Sem hierarquia de papéis customizados no MVP.
- Login via Supabase Auth (email/senha). O perfil de aplicação (`tenant_id`, `role`, `name`) vive na tabela `users`, não nos metadados do Supabase Auth.
- Isolamento B2B é garantido por RLS no Postgres, não por filtros manuais no Flutter.

## Estrutura

- `models/` — `UserRole` (enum), `AppUser` (perfil + tenant + role).
- `repositories/auth_repository.dart` — comunicação pura com Supabase Auth e tabela `users`.
- `services/permissions_service.dart` — regras de RBAC (quem pode ver/fazer o quê).
- `controllers/auth_controller.dart` — `AsyncNotifier<AppUser?>` (Riverpod, sem codegen) expõe o estado de sessão para UI e roteador.

## Casos de borda conhecidos

- Nenhum ainda. Preencher esta seção após o primeiro bug real corrigido (gatilho 1 do SOLUS.md).
