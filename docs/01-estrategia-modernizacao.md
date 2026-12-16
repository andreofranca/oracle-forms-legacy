# Estratégia de modernização de legado Oracle Forms & Reports

## Antes de modernizar, responda

1. **Qual dor concreta a modernização resolve?** Custo de licença, falta de profissionais, integração impossível, risco de suporte. "É velho" não é dor.
2. **O que acontece se nada mudar em 2 anos?** Se a resposta é "continua rodando", a urgência é outra.
3. **Quem usa, quantas telas, quais relatórios são críticos?** Inventário antes de arquitetura.
4. **Onde mora a regra de negócio hoje?** Trigger de Forms, PL/SQL, ou os dois divergindo?

## Quando NÃO modernizar (ainda)

- Sistema estável, sem demanda de integração, equipe que domina a stack.
- Modernização motivada só por estética, sem ganho operacional medível.
- Janela de negócio crítica (fechamento, fiscalização, pico sazonal).

Nesses casos, o investimento certo é sustentação bem feita: tuning, backup testado, documentação e remoção de regra duplicada.

## Por onde começar quando modernizar

1. **Inventário e classificação** das telas/relatórios: críticos, usados, mortos.
2. **Extrair a regra para PL/SQL em package** (ver `plsql/validacoes_forms.sql`): a tela passa a chamar a package; a regra ganha um dono só.
3. **Expor por API REST** o que outros sistemas precisam consumir (ver repositório `java-quarkus-oracle-api`).
4. **APEX para telas internas novas** sobre o mesmo banco, sem migrar dados.
5. **Aposentar por fatias**, medindo erro e performance a cada entrega.

## Erros clássicos

- Big bang: reescrever tudo e descobrir a regra escondida no trigger em produção.
- Duplicar a regra na stack nova "temporariamente" — o temporário vira permanente e divergente.
- Migrar relatório sem conferir o número final com o usuário dono do relatório.
