---
name: The countably infinite power of the diamond row space
family: diamond-row-powers
requires: [diamond]
hypothesis: [infinite]
hypothesis_phrase: '$J$ is countably infinite'
witness:
  C: 'TopologyByExample.DiamondRows.Construction.ofDiamond required_pos_diamond'
  J: 'ℕ'
example: 'the countably infinite power of the diamond row space'
example_name: 'The countably infinite power of the diamond row space'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.DiamondRowsConsequences
forms:
  subject: 'the countably infinite power of the diamond row space'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Take the product of countably infinitely many copies of the
[diamond row space](../diamond-rows/index.md).

## Description

The power is [hereditarily Lindelöf](../../families/diamond-row-powers/values/hereditarily-lindelof.md)
and embeds in a [topological $W$-group](../../families/diamond-row-powers/values/embeds-in-w-group.md).
It is [not a D-space](../../families/diamond-row-powers/values/van-douwen-d-space.md).
A subspace is [first countable exactly when it is separable](../../families/diamond-row-powers/results/subspaces.md),
and in either case it has a countable base.
