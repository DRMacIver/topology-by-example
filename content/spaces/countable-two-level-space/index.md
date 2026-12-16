---
name: Countable two-level space with two maximal points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoTops.CountableCrown
  module: TopologyByExample.Theorems.AlgebraicTopology.Bundle04
forms:
  subject: the countable two-level space with two maximal points
---
## Definition

Let $G$ be the free group on countably infinitely many generators.
The points are $a,b$ and one point $p_g$ for each $g\in G$.
A set is open if it contains both $a$ and $b$ whenever it contains
any $p_g$. This condition holds for the empty set and the whole space
and is preserved by arbitrary unions and finite intersections.

## Description

The space is [countably infinite](countably-infinite.md),
[locally finite](locally-finite.md) and [path connected](path-connected.md).
A [covering with group $G$](../../theorems/two-level-group-cover.md)
gives a fundamental group which is [nonabelian](abelian-fundamental-group.md)
and [not finitely generated](finitely-generated-fundamental-group.md).
