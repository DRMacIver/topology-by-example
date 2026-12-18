---
name: Four-point indiscrete space
aliases: []
family: indiscrete-spaces
hypothesis:
- nontrivial
hypothesis_phrase: $X$ has at least two points
order: 6
example: the four-point set $\{0, 1, 2, 3\}$
example_name: four-point indiscrete space
witness:
  X: WithTopology (Fin 4) ⊤
witness_proofs:
  nontrivial: TopologyByExample.SmallPropertySetWitnesses.indiscreteFour_nontrivial
construction: base
lean:
  module: TopologyByExample.Spaces.SmallPropertySetWitnesses
forms:
  subject: the four-point indiscrete space
---
## Definition

The **four-point indiscrete space** is the four-point set $\{0, 1, 2, 3\}$ with the indiscrete topology, in which the only open sets are the empty set and the whole space.

## Description

It belongs to the [family of indiscrete spaces](../../families/indiscrete-spaces/index.md), is [finite](finite.md), has [at least four points](at-least-four-points.md), and is [not biconnected](biconnected.md) because $\{0, 1\}$ and $\{2, 3\}$ partition it into two disjoint two-point connected subsets.
