1. Visão Geral e Escopo do Solus_net

Objetivo: O Solus_net é uma plataforma B2B SaaS focada em otimizar a operação de empresas integradoras de energia solar. O sistema resolve o gargalo operacional desde a captação do cliente até a instalação das placas, garantindo que a empresa não perca dinheiro com propostas mal dimensionadas ou falhas na execução.

Para o MVP, o escopo é estritamente utilitário e focado em fechar o ciclo básico de vendas e execução:


Gestão de Leads/Clientes (CRM Básico): Cadastro rápido de potenciais clientes e contas de luz.


Motor de Dimensionamento (Core): Cálculo algorítmico do tamanho do sistema fotovoltaico (kWp) com base no consumo médio (kWh) e na irradiação solar da região, gerando propostas comerciais padronizadas.


Gestão de Projetos (Instalação): Acompanhamento do status da instalação (Vistoria, Homologação na Concessionária, Execução).


Multi-tenancy B2B: Isolamento absoluto de dados. A integradora "A" jamais pode ver os dados, clientes ou propostas da integradora "B".

2. Requisitos Funcionais (O que o sistema faz)
Autenticação e Autorização com RBAC (Role-Based Access Control: Admin/Dono, Vendedor, Instalador).

Cadastro de Clientes e upload de faturas de energia (imagens/PDFs).

Calculadora de Dimensionamento Solar (Input: Consumo em kWh. Output: Quantidade de painéis, potência do inversor, estimativa de geração).

Geração de Proposta Comercial em formato limpo e legível.

Kanban ou lista de status para acompanhamento das etapas de engenharia e instalação.

Modo Offline-First parcial: O aplicativo mobile deve permitir que o Instalador acesse dados da obra e tire fotos mesmo sem internet (no telhado do cliente), sincronizando quando houver conexão.

3. Requisitos Não Funcionais (Como o sistema faz)

Desempenho: Carregamento de dados críticos em menos de 2 segundos.


Segurança B2B: Implementação rigorosa de RLS (Row Level Security) no banco de dados para garantir o multi-tenancy.


Pragmatismo UI/UX: Interface utilitária (foco na leitura de dados e inserção rápida). Sem animações supérfluas no MVP.

4. Stack Tecnológica

Frontend/Mobile: Flutter (Dart). Código único para Android, iOS e Web (painel administrativo).


Backend/BaaS: Supabase (PostgreSQL para dados relacionais, Auth para gestão de usuários B2B, Storage para fotos de vistorias e plantas elétricas).


Padrão Arquitetural Alvo: Feature-Driven Development / Clean Architecture simplificada.


pages/ e widgets/: Interface visual reativa.


controllers/ (ou providers/ via Riverpod): Injeção de dependência e gerenciamento de estado.


services/: Lógica de negócio (ex: O algoritmo matemático de dimensionamento solar).


repositories/: Comunicação pura com Supabase (com tratamento de cache local para o modo offline).


Diretriz de Módulos: A pasta lib/domain/ será dividida em ecossistemas de negócio (auth/, crm/, sizing/, projects/). Cada pasta deve conter seu próprio .md com as regras de negócio.

5. Modelo de Dados (Supabase)
Tabelas centrais focadas em normalização e isolamento B2B:


Tenants (Companies): As empresas integradoras (nossos clientes finais).


Users: Funcionários associados a um tenant_id obrigatório.


Clients: Os clientes finais (quem vai comprar as placas), linkados a um tenant_id.


Proposals: O coração do sistema. Contém o cálculo gerado, status (pendente, aprovada, rejeitada), valor e referências de módulos/inversores.


Projects/Installations: Gerado automaticamente após a aprovação de uma Proposal. Controla as etapas físicas.


Equipments (Catálogo): Tabela global ou por tenant contendo a potência e preço dos painéis e inversores utilizados.

6. Diretrizes de Refatoração (Ciclo PDCA) e Filosofia
Nenhuma reescrita global será feita. Código pragmático e direto.


Plan: Definir estruturas de dados primeiro. O banco dita a regra, o Flutter apenas reflete o estado.


Do: Escrever módulos isolados. UI "burra", regras no serviço.


Check: Revisar vazamento de estado, regras do RLS do Supabase (CyberSec) e flutter analyze.


Act: Definir Breakpoint obrigatório. Código validado é enviado para o GitHub, fazemos uma pausa e só então iniciamos a próxima feature.

7. Ordem de Execução do Desafio (Roadmap do MVP)

Fase 1 (Concluída): Estabilização da Base e Arquitetura. (Configuração Supabase, Auth multi-tenant via RLS, roteamento e injeção de dependência) .


Fase 2 (Atual): Módulo CRM (Cadastro de Clientes e visualização em lista).


Fase 3: Motor de Dimensionamento e Propostas (O core value B2B. Lógica matemática separada da UI).


Fase 4: Gestão de Projetos (Acompanhamento das instalações offline/online).


Fase 5: Dashboard Analítico (Visão do Dono da Integradora - Taxa de conversão e obras em andamento).

8. Política de Testes e Qualidade
Foco absoluto em Testes de Unidade para a camada de services/ (especialmente o Motor de Dimensionamento). Errar o cálculo de painéis custa dinheiro real ao nosso cliente.

Testes de widget apenas para fluxos críticos (ex: submissão de proposta).

Mock do Supabase utilizando mocktail é mandatório.

9. Gatilhos de Atualização Contínua do SOLUS.md

Gatilho 1: Aprendizado com falhas lógicas e de cálculo no Motor de Dimensionamento devem gerar atualizações imediatas nos arquivos de domínio (sizing.md).


Gatilho 2: Conclusão do ciclo "Act" aciona a marcação de fase (Concluída) no Roadmap e inicia o próximo ciclo.

10. Aprendizados (Fase 1)

Riverpod sem codegen: `riverpod_generator`/`riverpod_annotation` na versão compatível com o Riverpod 3.3.x exigem uma versão do `analyzer` que colide com o SDK Flutter atual (^3.10.7). Decisão: escrever providers manualmente (`Provider`, `AsyncNotifier`/`AsyncNotifierProvider`), sem build_runner. Reavaliar apenas se uma versão futura do riverpod_generator resolver a colisão.

API do Supabase Auth mudou nomenclatura: `anonKey` foi renomeado para `publishableKey` no `Supabase.initialize` (gotrue 2.2x). Usar sempre `publishableKey` para não cair em warning de depreciação.

`AsyncValue.valueOrNull` não existe no Riverpod 3 — o getter correto (já nullable) é `AsyncValue.value`.

`flutter_dotenv` exige que o `.env` seja listado em `flutter: assets:` no pubspec.yaml para ser carregado via `rootBundle`, tanto em debug quanto em release/web.

Android não inclui `<uses-permission android:name="android.permission.INTERNET"/>` por padrão no template do `flutter create` — sem isso, chamadas ao Supabase falham silenciosamente em builds Android.

Verificação de UI/emulador é exceção, não rotina: o foco de qualidade do projeto é teste unitário (mocktail) na camada `services/`/`controllers/`, conforme item 8. Rodar o app em emulador/browser serve só para validar integrações pontuais (ex.: credenciais reais do Supabase), não para validar features.