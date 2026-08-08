# AGENTS.md

Este repositório provê prompts e agentes para um fluxo de Spec-Driven Development (SDD) no GitHub Copilot Chat.

## Comportamento global

- Use este fluxo para gerar e revisar artefatos em `doc-specs/` antes de partir para a implementação.
- Não invente requisitos: baseie-se apenas no conteúdo da tarefa e nos artefatos existentes.
- Não inicie implementação sem um `spec.md` claro e revisado.
- Mantenha as instruções curtas, estáveis e orientadas ao processo.

## Limites

- Não implemente código de produção sem passagem prévia pelo fluxo de especificação.
- Não substitua revisão humana por decisões automáticas do agente.
- Não torne este `AGENTS.md` um documento técnico extenso.

## Arquivos especializados

- `docs/fluxo-sdd.md` — fluxo do processo SDD.
- `docs/convencoes.md` — convenções e regras do fluxo.
- `doc-specs/tarefa.txt` — entrada bruta da demanda.
- `doc-specs/prd.md` — definição funcional e de escopo.
- `doc-specs/spec.md` — especificação técnica para implementação.
- `prompts/*.prompt.md` — prompts acionáveis para o GitHub Copilot Chat.
