---
name: The countably infinite power of the delayed row space
family: delayed-row-powers
requires: [ch]
hypothesis: [infinite]
hypothesis_phrase: '$J$ is countably infinite'
witness:
  C: 'TopologyByExample.DelayedRows.Construction.ofCH required_pos_ch'
  J: 'ℕ'
example: 'the countably infinite power of the delayed row space'
example_name: 'The countably infinite power of the delayed row space'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.DelayedRowsSpace
forms:
  subject: 'the countably infinite power of the delayed row space'
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md) and give
the sequences of points of the [delayed row space](../delayed-rows/index.md)
the product topology.

## Description

The space contains a [Cantor set](../../families/delayed-row-powers/values/contains-cantor-set.md).
All countable powers of all its subspaces are
[hereditarily Lindelöf](../../families/delayed-row-powers/results/subpowers.md).
Nevertheless SET can [win both decreasing set games](../../families/delayed-row-powers/results/games.md).
