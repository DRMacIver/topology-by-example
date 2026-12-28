---
name: The square of the delayed row space
family: delayed-row-powers
requires: [ch]
hypothesis: [finite]
hypothesis_phrase: '$J$ is finite, here a two-element set'
witness:
  C: 'TopologyByExample.DelayedRows.Construction.ofCH required_pos_ch'
  J: 'Fin 2'
example: 'the square of the delayed row space'
example_name: 'The square of the delayed row space'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.DelayedRowsSpace
forms:
  subject: 'the square of the delayed row space'
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md) and take
the product of two copies of the [delayed row space](../delayed-rows/index.md).

## Description

Every [countably compact subspace](../../families/delayed-row-powers/results/compact.md)
has a countable base. The square itself is
[nonseparable](../../families/delayed-row-powers/values/separable.md),
even though restricting both rows to a fixed countable set of
columns gives a [continuous injection into a metrizable space](../../families/delayed-row-powers/values/submetrizable.md).
