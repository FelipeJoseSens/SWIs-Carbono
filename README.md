# Sistema Especialista: Mercado de Carbono (SWI-Prolog)

Projeto de exemplo para a disciplina de Programação Lógica.
Desenvolvido por: <Seu Nome> (@seuGitHub)

## Estrutura
/ src/
  - main.pl      % menu e orquestração
  - kb.pl        % fatos e parâmetros (quotas, grupos)
  - rules.pl     % regras e meta/1
  - ui.pl        % perguntas e assert das observações
  - explain.pl   % impressão da trilha de regras

## Como executar (Windows / Linux / macOS)
1. Abra o terminal.
2. `cd` até a pasta do projeto que contém `src/`.
3. Execute `swipl` (SWI-Prolog).
4. No prompt do Prolog:
   ?- ['src/main.pl'].
   ?- start.

Siga as perguntas no console.

## Exemplo de uso
- Informe setor: `industria`
- Emissão reportada: `1500`
- Compensações anteriores: `200`
- Possui plano de redução? `s`
- Projeto de compensação ativo? `n`

O sistema calculará a emissão líquida, classificará o risco, sugerirá ações e exibirá a trilha de regras.

## Observações
- Valores de quotas e prazos são fictícios para fins de avaliação.
- O sistema registra as regras disparadas (fired/1) para explicar a justificativa do resultado.
