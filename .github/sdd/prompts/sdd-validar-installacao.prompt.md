---
name: "sdd-validar-installacao"
description: "Valida e corrige a instalação dos prompts SDD para que os comandos Copilot Chat acionem os agentes corretamente."
---

caveman mode

Execute este prompt como um agente instalador SDD.

Leia o repositório e verifique a instalação atual dos prompts no VS Code:

- confirme que todos os arquivos `*.prompt.md` do fluxo SDD estão presentes em `%APPDATA%\Code\User\prompts`
- confirme que os metadados `name`, `description`, `agent` e `mode` estão corretos
- confirme que o script `setup-sdd-prompts.bat` copia os prompts recursivamente e sobrescreve arquivos existentes
- confirme que o `README.md` descreve o procedimento correto de instalação e uso

Se houver problemas:

- identifique as correções necessárias para o script de instalação
- ajuste o frontmatter dos prompts para garantir que o Copilot reconheça os comandos `/sdd-*`
- documente a sequência de validação e a correção recomendada

No final, produza:

1. uma lista curta de arquivos que precisam ser corrigidos;
2. uma descrição clara do que foi ajustado;
3. os comandos exatos para validar a instalação no PowerShell ou cmd;
4. uma recomendação final sobre como testar os comandos Copilot.
