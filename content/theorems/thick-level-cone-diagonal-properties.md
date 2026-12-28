---
name: Diagonals and closed pseudocharacter in thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
  - [~result.small-diagonal, arg1.t1]
  - [~arg1.small-diagonal, ~arg1.t1, result.small-diagonal]
  - [~result.gdelta-diagonal, arg1.gdelta-diagonal]
  - [~arg1.gdelta-diagonal, result.gdelta-diagonal]
  - [~result.countable-closed-pseudocharacter, arg1.countable-closed-pseudocharacter]
  - [~arg1.countable-closed-pseudocharacter, result.countable-closed-pseudocharacter]
status: lean
lean: TopologyByExample.LevelCone.smallDiagonal_thick
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.LevelCone.smallDiagonal_thick.mp h).1,
  fun h ↦ (TopologyByExample.LevelCone.smallDiagonal_thick.mp h).2,
  fun h k ↦ TopologyByExample.LevelCone.smallDiagonal_thick.mpr ⟨h, k⟩,
  TopologyByExample.LevelCone.gdeltaDiagonal_iff.mp,
  TopologyByExample.LevelCone.gdeltaDiagonal_iff.mpr,
  TopologyByExample.LevelCone.countableClosedPseudocharacter_iff.mp,
  TopologyByExample.LevelCone.countableClosedPseudocharacter_iff.mpr⟩
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) over $X$
has a [small diagonal](../properties/small-diagonal.md) if and only
if $X$ is [$T_1$](../properties/t1.md) and has a small diagonal.
The cone has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
or [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
if and only if $X$ has the respective property.

## Proof

As in the [thin level cone](thin-level-cone-diagonal-properties.md),
the space of levels $S^+$ is second countable and Urysohn, and
adjoining the apex preserves each of the three properties of the
open product. The same proof applies except for the small diagonal
condition on the product. Here $S^+$ is uncountable, so
[the product rule](product-small-diagonal.md) requires $X$ to be
$T_1$. With $X$ also having a small diagonal, this condition suffices
since $S^+$ itself is $T_1$ with a small diagonal. $\blacksquare$
