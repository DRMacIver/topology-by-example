---
name: Sum of finite chains
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteChainSum.Space
  module: TopologyByExample.Spaces.FiniteChainSum
forms:
  subject: the sum of finite chains
---
## Definition

For each $n\in\mathbb N$ give $C_n=\{0,\ldots,n\}$ the topology
of upper sets. Take the disjoint union of all the $C_n$ with the
sum topology. Thus an open set meets each chain in a final segment,
possibly empty.

## Description

This [countable](countable.md) [$T_0$](t0.md) space has a
[locally finite base](locally-finite-base.md), yet the
[Cantor–Bendixson derivatives remain nonempty](finite-cantor-bendixson-rank.md)
at every finite stage.
