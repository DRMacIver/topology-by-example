---
name: Regular $G_\delta$-diagonals in thick level cones
kind: transfer
operator: thick-level-cone
rule: iff-all
property: regular-gdelta-diagonal
status: lean
lean: TopologyByExample.LevelCone.regularGDeltaDiagonal_iff
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) over $X$
has a [regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
if and only if $X$ does.

## Proof

Apply the argument for the [thin level cone](thin-level-cone-regular-gdelta-diagonal.md).
The space of levels and the cone over a singleton are again
[second countable](thick-level-cone-bases.md) and
[Urysohn](thick-level-cone-separation.md). The projection forgetting
the base coordinate still separates the apex from every other point.
Every point apart from the apex again has a neighbourhood of bounded
level, so adjoining the squares of the tails to product diagonal
neighbourhoods gives the same separation of the remaining pairs.
Each slice is a copy of $X$, giving the converse. $\blacksquare$
