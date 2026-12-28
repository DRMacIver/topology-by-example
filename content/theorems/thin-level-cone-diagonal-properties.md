---
name: Diagonals and closed pseudocharacter in thin level cones
kind: transfer
operator: thin-level-cone
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
  - [~arg1.small-diagonal, result.small-diagonal]
  - [~result.gdelta-diagonal, arg1.gdelta-diagonal]
  - [~arg1.gdelta-diagonal, result.gdelta-diagonal]
  - [~result.countable-closed-pseudocharacter, arg1.countable-closed-pseudocharacter]
  - [~arg1.countable-closed-pseudocharacter, result.countable-closed-pseudocharacter]
status: lean
lean: TopologyByExample.LevelCone.smallDiagonal_thin
lean_proof: >-
  ⟨TopologyByExample.LevelCone.smallDiagonal_thin.mp,
  TopologyByExample.LevelCone.smallDiagonal_thin.mpr,
  TopologyByExample.LevelCone.gdeltaDiagonal_iff.mp,
  TopologyByExample.LevelCone.gdeltaDiagonal_iff.mpr,
  TopologyByExample.LevelCone.countableClosedPseudocharacter_iff.mp,
  TopologyByExample.LevelCone.countableClosedPseudocharacter_iff.mpr⟩
---
## Statement

The [thin level cone](../operators/thin-level-cone.md) over $X$
has a [small diagonal](../properties/small-diagonal.md),
a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) or
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
if and only if $X$ has the respective property.

## Proof

All three properties pass to subspaces, and each level coordinate
gives a copy of $X$. For the other direction, write $S$ for the space
of levels. It is second countable and Urysohn, hence has a
[regular $G_\delta$-diagonal](urysohn-lindelof-deleted-square-imply-regular-gdelta-diagonal.md)
since its deleted square is second countable and therefore Lindelöf.
In particular $S$ has all three properties. They pass from $X$ to
the open product $X\times S$ by the product rules for
[small diagonals](product-small-diagonal.md),
[$G_\delta$-diagonals](product-gdelta-diagonal.md) and
[countable closed pseudocharacter](product-countable-closed-pseudocharacter.md).
For the small diagonal rule, $S$ is countable and $T_1$.

The apex $p$ is a closed $G_\delta$ point, so
[adjoining it preserves a small diagonal](closed-gdelta-point-small-diagonal.md).
A $G_\delta$-diagonal in the open product remains $G_\delta$ in the
whole square. Adding the $G_\delta$ singleton $\{(p,p)\}$ gives
the desired diagonal.

Finally, the closures of the countably many basic tails at $p$ meet
only in $p$, since every other point has a neighbourhood of bounded
level. At each other point take countably many open sets in the
product whose closures there meet only in that point. Intersect each
set with a fixed open neighbourhood of bounded level. Their closures
in the cone now miss the apex and still meet only in the given point.
$\blacksquare$
