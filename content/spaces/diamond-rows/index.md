---
name: The diamond row space
family: diamond-row-powers
requires: [diamond]
hypothesis: [finite]
hypothesis_phrase: '$J$ is finite, here a singleton'
witness:
  C: 'TopologyByExample.DiamondRows.Construction.ofDiamond required_pos_diamond'
  J: 'Unit'
example: 'the row space obtained under $\diamondsuit$'
example_name: 'The diamond row space'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.DiamondRowsConsequences
forms:
  subject: 'the row space obtained under $\diamondsuit$'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Take the subspace of $2^{\omega_1}$ consisting of the
[rows of a diamond construction](../../families/diamond-row-powers/index.md),
equivalently its one-factor power.

## Description

A clopen [neighbourhood assignment](../../families/diamond-row-powers/results/assignment.md)
has no closed discrete kernel. This happens even though the space is
[strongly $\mathrm{HFC}_w$](../../families/diamond-row-powers/results/strong-hfc.md)
and its [countable power](../diamond-rows-countable/index.md)
is hereditarily Lindelöf.

The [closure of a countable set](../../families/diamond-row-powers/results/closures.md)
is countable. So is every [first countable subspace](../../families/diamond-row-powers/results/finite-first.md).
