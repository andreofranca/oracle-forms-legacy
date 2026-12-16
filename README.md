# Oracle Forms & Reports — Legado e Modernização

Guia prático, autoral, de quem trabalhou com Oracle Forms & Reports por 18 anos: como sustentar o legado com segurança e modernizar por partes, sem big bang e sem parar a operação.

Parte do portfólio de André de Oliveira França — Especialista Oracle | Desenvolvedor Back-end Sênior. Série **Oracle na Prática** no [LinkedIn](https://www.linkedin.com/in/andre-o-franca).

## Conteúdo

- [`docs/01-estrategia-modernizacao.md`](docs/01-estrategia-modernizacao.md) — quando modernizar, quando não modernizar e por onde começar
- [`docs/02-da-tela-para-api.md`](docs/02-da-tela-para-api.md) — extrair regra de negócio do Forms para API REST sem quebrar quem usa
- [`plsql/validacoes_forms.sql`](plsql/validacoes_forms.sql) — validações que saem do trigger para package reutilizável

## Princípios

1. **Legado que paga as contas merece respeito.** Modernizar é decisão de risco, não de moda.
2. **Regra de negócio duplicada é dívida.** Tela, relatório e API precisam ler da mesma fonte.
3. **Migração por fatias.** Uma funcionalidade por vez, com caminho de volta.
4. **Medir antes e depois.** Performance e erro em produção decidem a próxima fatia.

## Arquitetura da modernização

```mermaid
flowchart LR
    F[Forms & Reports<br/>em produção] -->|1 extrai regra| PK[Package PL/SQL<br/>fonte única]
    PK --> F
    PK -->|2 expõe| API[API REST / APEX]
    API --> N[Nova tela]
    F -.->|3 aposenta por fatia| N
```

## O que este projeto demonstra

- Estratégia de modernização de legado sem big bang
- Análise de impacto e migração de regra de tela para o banco
- Decisão técnica baseada em risco, não em moda
