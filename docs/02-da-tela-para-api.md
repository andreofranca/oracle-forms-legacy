# Da tela Forms para a API REST, sem quebrar quem usa

Padrão de extração em três tempos, usado em modernização de legado Oracle:

## Tempo 1 — A regra ganha um dono (PL/SQL)

A validação que vivia no trigger `WHEN-VALIDATE-ITEM`/`KEY-COMMIT` vai para uma package no banco. O Forms passa a chamar a package. Comportamento idêntico, regra num lugar só.

## Tempo 2 — A API chama a mesma regra

A API REST (Quarkus/Java) chama a mesma package, ou a mesma tabela com as mesmas validações no Service. Nada de reimplementar a regra "parecida" em Java: ou chama a fonte oficial, ou a fonte oficial muda de lugar com teste comparando os dois lados.

## Tempo 3 — A tela nova consome a API

Front novo ou APEX consome a API. A tela Forms antiga continua no ar até a nova provar, em produção, que cobre o fluxo inteiro — inclusive os relatórios e as exceções que só aparecem no fechamento do mês.

## Checklist de cada fatia

- [ ] Regra extraída e testada fora da tela
- [ ] API com idempotência nos POSTs que alteram estado
- [ ] Log de erro estruturado dos dois lados (Forms e API)
- [ ] Plano de volta: como desligar a fatia nova e voltar ao Forms
- [ ] Usuário dono validou os números, não só a tela
