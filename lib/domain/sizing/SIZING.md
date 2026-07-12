# Domínio: sizing

Motor de Dimensionamento e Propostas — o core value do Solus_net (SOLUS.md #1, #2, #8, Fase 3 do roadmap).

## Regras de negócio

- Input: consumo médio em kWh (da fatura de energia) + irradiação solar da região do cliente.
- Output: quantidade de painéis, potência do inversor e estimativa de geração — usados para montar a `Proposal`.
- **Errar o cálculo custa dinheiro real ao cliente da integradora.** Por isso o algoritmo deve viver isolado em `services/`, 100% desacoplado de UI e Supabase, com cobertura de teste de unidade obrigatória e prioritária sobre qualquer outro módulo (SOLUS.md #8).
- `Proposal` guarda o cálculo gerado, status (`pendente`, `aprovada`, `rejeitada`), valor e referências de módulos/inversores do catálogo `Equipments`.
- `Equipments` (catálogo de painéis/inversores) pode ser global ou por tenant — decisão de schema a confirmar na Fase 3.

## Estrutura (a criar — Fase 3)

- `services/sizing_engine.dart` — algoritmo puro de dimensionamento (kWh + irradiação → kWp, painéis, inversor).
- `models/` — `Proposal`, `Equipment`.
- `repositories/` — `ProposalRepository`, `EquipmentRepository`.
- `controllers/` (Riverpod) — geração e listagem de propostas.

## Casos de borda conhecidos

- Nenhum ainda — módulo não implementado (Fase 1 em andamento). Este arquivo deve ser atualizado imediatamente após qualquer falha lógica/de cálculo corrigida (Gatilho 1 do SOLUS.md).
