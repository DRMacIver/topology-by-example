---
name: The square of the diamond row space
family: diamond-row-powers
requires: [diamond]
hypothesis: [finite]
hypothesis_phrase: '$J$ is finite, here a two-element set'
witness:
  C: 'TopologyByExample.DiamondRows.Construction.ofDiamond required_pos_diamond'
  J: 'Fin 2'
example: 'the square of the diamond row space'
example_name: 'The square of the diamond row space'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.DiamondRowsConsequences
forms:
  subject: 'the square of the diamond row space'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Give the Cartesian square of the
[diamond row space](../diamond-rows/index.md) the product topology.

## Description

Every subspace is [ultraparacompact](../../families/diamond-row-powers/results/ultra.md).
The square is [submetrizable](../../families/diamond-row-powers/values/submetrizable.md)
but has [uncountable $\pi$-character](../../families/diamond-row-powers/values/countable-pi-character.md).
Its [countably compact subspaces](../../families/diamond-row-powers/results/finite-compact.md)
are countable. The diagonal is a closed copy of the factor, so
the square [fails the D-property](../../families/diamond-row-powers/values/van-douwen-d-space.md).
