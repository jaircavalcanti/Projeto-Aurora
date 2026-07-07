# Regras de Design

## Escopo da Sprint 0

Não criar gameplay nesta etapa. Qualquer ideia mecânica deve ser registrada em documentação ou rascunhos dentro de `design/`.

## Direção Visual

- Priorizar leitura clara de silhuetas, pontos de interesse e caminhos.
- Usar contraste de luz como elemento de orientação.
- Evitar excesso de detalhe em assets temporários.
- Separar exploração visual (`concept-art/`) de assets prontos para jogo (`game/`).

## Experiência

- O jogador deve entender o objetivo imediato pela composição da cena.
- Interações futuras devem ser simples de perceber e difíceis de acionar por acidente.
- O protótipo deve favorecer iteração rápida sobre acabamento prematuro.

## Técnica

- Manter cenas pequenas e nomeadas por responsabilidade.
- Evitar dependências globais antes de existir necessidade real.
- Preferir dados editáveis no Godot Inspector quando isso acelerar testes.
- Registrar decisões estruturais em `docs/` antes de espalhá-las pelo projeto.

## Conteúdo

Tudo que ainda for referência externa deve ficar em `references/`. Materiais autorais exploratórios ficam em `concept-art/`. Diagramas e fluxos ficam em `design/`.
