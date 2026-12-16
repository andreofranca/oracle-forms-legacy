# Checklist de análise de impacto em legado Forms & Reports

Antes de alterar uma tela, um relatório ou uma package em produção,
percorra esta lista. Em legado, o risco raramente está no código que
você está vendo — está em quem depende dele sem você saber.

## 1. Quem usa

- [ ] Quais perfis/áreas usam a tela ou o relatório? Com que frequência?
- [ ] Existe rotina de fechamento (diário/mensal) que depende da saída?
- [ ] O relatório alimenta outro sistema, planilha ou obrigação fiscal?

## 2. Dependências no banco

- [ ] `DBA_DEPENDENCIES`: quem referencia as tabelas/packages alteradas?
- [ ] Triggers nas tabelas envolvidas — a regra mora na tela ou no banco?
- [ ] Jobs (`DBMS_SCHEDULER`) que leem/escrevem nas mesmas tabelas?
- [ ] Views e sinônimos que mascaram o objeto real?

## 3. Regra de negócio

- [ ] A validação existe só no trigger do Forms ou também no banco?
      Se só na tela, qualquer outro canal grava sem validar.
- [ ] Há valores "mágicos" (códigos fixos) que outro módulo espera?
- [ ] A mudança altera totalizadores que o financeiro confere?

## 4. Plano de entrada e saída

- [ ] Dá para entregar em fatia pequena, com a tela antiga ainda viva?
- [ ] Existe volta atrás (rollback) sem perda de dados gravados?
- [ ] Janela de implantação fora do horário de pico/fechamento?

## 5. Depois de subir

- [ ] Conferir logs de erro e sessões presas na primeira hora
- [ ] Validar com um usuário real da área, não só com teste técnico
- [ ] Registrar o que mudou, onde e por quê — o próximo a mexer agradece

> Regra de bolso: em legado, primeiro entenda por que está assim.
> Quase sempre existe um motivo — e ele costuma ser um fechamento,
> uma obrigação fiscal ou um cliente específico.
