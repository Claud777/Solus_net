# Domínio: crm

Gestão de Leads/Clientes — CRM Básico (SOLUS.md #1, #2, Fase 2 do roadmap).

## Regras de negócio

- Cadastro rápido do cliente final (`Clients`), sempre linkado ao `tenant_id` de quem cadastrou.
- Upload de faturas de energia (imagens/PDFs) via Supabase Storage, associado ao cliente.
- Um `Client` pertence a um único tenant e nunca é visível para outra integradora (RLS).
- Listagem em lista simples — sem funil de vendas elaborado no MVP (isso é responsabilidade do futuro módulo de proposals/sizing).

## Estrutura (a criar — Fase 2)

- `models/` — `Client`.
- `repositories/` — `ClientRepository` (CRUD + upload de fatura no Storage).
- `services/` — validações de cadastro (ex: consumo em kWh obrigatório para o motor de dimensionamento).
- `controllers/` (Riverpod) — listagem e formulário de cliente.
- `pages/`, `widgets/` — tela de lista e formulário de cadastro.

## Casos de borda conhecidos

- Nenhum ainda — módulo não implementado (Fase 1 em andamento).
