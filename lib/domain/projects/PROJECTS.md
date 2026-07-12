# Domínio: projects

Gestão de Projetos/Instalação (SOLUS.md #1, #2, Fase 4 do roadmap).

## Regras de negócio

- Um `Project`/`Installation` é gerado automaticamente quando uma `Proposal` é aprovada — nunca criado manualmente do zero.
- Etapas físicas acompanhadas: Vistoria → Homologação na Concessionária → Execução (Kanban ou lista de status).
- Modo Offline-First parcial obrigatório: o Instalador precisa acessar dados da obra e tirar fotos sem internet (no telhado do cliente), sincronizando quando houver conexão. Isso implica cache local na camada `repositories/` deste módulo.
- RBAC: apenas `instalador` e `admin` avançam etapas de instalação (ver `PermissionsService.canManageInstallations` em `[[AUTH]]`).

## Estrutura (a criar — Fase 4)

- `models/` — `Project`/`Installation`, enum de etapas.
- `repositories/` — `ProjectRepository` com suporte a cache local (offline-first) e sincronização.
- `services/` — regras de transição de etapa.
- `controllers/` (Riverpod) — estado do Kanban/lista e sincronização.
- `pages/`, `widgets/` — Kanban/lista de status, tela de vistoria com upload de fotos offline.

## Casos de borda conhecidos

- Nenhum ainda — módulo não implementado (Fase 1 em andamento).
