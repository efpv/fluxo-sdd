# SDD Prompt Setup

Este repositório contém um conjunto de prompts e agentes para habilitar um fluxo de Spec-Driven Development (SDD) no GitHub Copilot Chat.

Ele foi projetado para publicar de forma simples e permitir que qualquer pessoa baixe, instale e use os comandos de SDD no VS Code.

## O que este repositório faz

- adiciona prompts de comando personalizados para o VS Code Copilot Chat
- fornece um fluxo SDD com três papéis principais: planejamento, implementação e revisão
- mantém os artefatos de especificação em `doc-specs/`
- documenta as regras e o processo em `AGENTS.md`, `docs/fluxo-sdd.md` e `docs/convencoes.md`

## Agentes disponíveis

Este repositório usa três agentes principais para o fluxo SDD:

- `sdd-planner.agent.md` — **SDD Planner**
  - gera os artefatos de planejamento `doc-specs/prd.md` e `doc-specs/spec.md`
  - interpreta a tarefa e analisa o contexto da codebase
  - não implementa código de produção

- `sdd-implementer.agent.md` — **SDD Implementer**
  - implementa a tarefa com base no `spec.md` e no `prd.md`
  - mantém as mudanças mínimas e aderentes ao estilo da codebase
  - descreve o que foi feito e o que ainda precisa de validação

- `sdd-reviewer.agent.md` — **SDD Reviewer**
  - revisa os artefatos e a implementação
  - avalia aderência, desvios, riscos e lacunas
  - fornece feedback objetivo antes de finalizar a entrega

## Como instalar

### Pré-requisitos

- Baixar o arquivo ZIP do repositório.
- Descompactar o conteúdo em uma pasta local (por exemplo: `Downloads/fluxo-sdd`).
- Instalar a extensão GitHub Copilot Chat no VS Code.

### Execução

1. Abra o VS Code.
2. Selecione a pasta raiz `fluxo-sdd` como workspace.
3. Copie a pasta `.github` do conteúdo descompactado para a raiz do projeto onde você deseja usar o fluxo.
   - Se estiver usando este repositório diretamente, mantenha a pasta `.github` na raiz do projeto.
   - Se estiver usando em outro projeto, cole a pasta `.github` dentro da raiz desse projeto antes de continuar.
4. Execute o script `setup-sdd-prompts.bat` localizado na raiz do projeto.
5. Localize e abra o arquivo `sdd-agents-md.prompt.md`.
6. Use o Copilot Chat para rodar o prompt (digite `/` para listar comandos).

### Observações

- O Copilot deve estar ativo e configurado para aceitar prompts personalizados.
- Caso os comandos não apareçam, recarregue a janela do VS Code com `Developer: Reload Window`.
- Se necessário, reinstale a extensão GitHub Copilot/Chat.

### Saída esperada

- Prompts carregados e prontos para uso diretamente na pasta original do projeto.
- Confirmação de que o Copilot reconhece e executa os comandos definidos.
- Ambiente configurado corretamente após rodar o `setup-sdd-prompts.bat`.

### O que o script faz

- procura recursivamente por arquivos `*.prompt.md` a partir do diretório do script e copia para `%APPDATA%\Code\User\prompts`
- cria a pasta de prompts do VS Code se ela não existir
- deixa os prompts prontos para o Copilot Chat tentar detectar os comandos

## Como usar

1. Crie ou atualize o arquivo `doc-specs/tarefa.txt` com a descrição bruta da demanda.
   - Este arquivo deve conter a informação original da tarefa, do jeito que você deseja que o agente organize.
2. Abra o Copilot Chat no VS Code.
3. Use o prompt `sdd-preparar-tarefa` ou procure pelo comando `/sdd-preparar-tarefa`.
4. O agente `SDD Planner` irá ler `doc-specs/tarefa.txt` e gerar o arquivo estruturado `doc-specs/tarefa.md`.
5. Em seguida, continue o fluxo com os prompts de planejamento, implementação e revisão:
   - `/sdd-gerar-prd` para criar `doc-specs/prd.md`
   - `/sdd-gerar-spec` para criar `doc-specs/spec.md`
   - `/sdd-implementar` para iniciar a implementação
   - `/sdd-revisar` para revisar a entrega

  ## Uso dos agentes e ordem de execução

  Siga esta sequência para executar o fluxo SDD de maneira previsível:

  1. Preparar a tarefa
    - Edite ou crie `doc-specs/tarefa.txt` com a descrição bruta da demanda.
    - No Copilot Chat, execute o comando `/sdd-preparar-tarefa` para gerar `doc-specs/tarefa.md`.

  2. Planejamento (SDD Planner)
    - Execute `/sdd-gerar-prd` — gera `doc-specs/prd.md` com visão, objetivos e critérios.
    - Execute `/sdd-gerar-spec` — gera `doc-specs/spec.md` com especificação técnica detalhada.

  3. Implementação (SDD Implementer)
    - Execute `/sdd-implementar` — o agente implementa os artefatos mínimos definidos em `spec.md`.

  4. Revisão (SDD Reviewer)
    - Execute `/sdd-revisar` — o agente revisa os artefatos e a implementação, listando pendências e sugestões.

  Notas:
  - Cada passo é idempotente: você pode repetir um prompt após ajustar os artefatos.
  - Se houver ambiguidade, os agentes registrarão perguntas no campo "Perguntas abertas" dos artefatos gerados.

  ## Exemplo de execução (teste rápido)

  1. Garanta que os prompts foram instalados (execute `setup-sdd-prompts.bat` e recarregue o VS Code).
  2. Use o arquivo de exemplo existente `doc-specs/tarefa.md` como ponto de partida.
  3. Abra o Copilot Chat e execute, na ordem, os comandos:

    - `/sdd-gerar-prd`
    - `/sdd-gerar-spec`
    - `/sdd-implementar`
    - `/sdd-revisar`

  4. Verifique que os arquivos foram criados/atualizados em `doc-specs/` e que, se aplicável, artefatos gerados (ex.: `index.html`) foram salvos na raiz do projeto.

  ## Manter o `sdd-installer`

  O instalador (`setup-sdd-prompts.bat` e `sdd-installer.agent.md`) foi mantido neste repositório para facilitar a instalação por terceiros. Mantenha-o se planeja compartilhar os prompts com colegas; caso queira remover no futuro, basta apagar os arquivos relacionados.

### Observação sobre `tarefa.txt`

- `doc-specs/tarefa.txt` é o ponto de partida do fluxo.
- Ele deve ser preenchido com a demanda real antes de iniciar o prompt `sdd-preparar-tarefa`.
- O agente não inventa requisitos: ele usa apenas o conteúdo desse arquivo para gerar `doc-specs/tarefa.md`.

## Estrutura do projeto

- `AGENTS.md` — regras gerais do fluxo SDD e limites de uso
- `README.md` — instruções de instalação e uso
- `prompts/` — arquivos de prompt que são copiados para o VS Code
- `agents/` — definições de agentes SDD
- `doc-specs/` — artefatos de tarefa, PRD e especificação técnica
- `docs/` — documentação do fluxo e das convenções

## Observações importantes

- O script só configura os prompts localmente; ele não altera as configurações internas do VS Code nem instala extensões automaticamente.
- Se o comando `/sdd` não aparecer imediatamente, confirme que o Copilot Chat está ativo e reinicie o VS Code.
- Este repositório é ideal para quem quer testar um fluxo SDD com prompts personalizados no Copilot Chat.
