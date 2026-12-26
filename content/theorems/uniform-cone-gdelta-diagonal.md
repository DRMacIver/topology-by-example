---
name: "The diagonal of a uniform-height cone"
kind: transfer
operator: uniform-cone
rule: iff-all
property: gdelta-diagonal
status: lean
lean: TopologyByExample.UniformCone.gdeltaDiagonal_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) on $X$ has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) exactly when $X$ does.

## Proof

*From the base to the cone.* Suppose $X$ has a $G_\delta$ diagonal.
The positive cylinder $X\times(0,1]$ has a $G_\delta$ diagonal by pulling back the
diagonals of the two factors and intersecting. Its square is open in
the square of the cone, so this part of the diagonal is still a
$G_\delta$ there. The remaining pair is the inverse image of $(0,0)$
under the two height maps. A finite union of $G_\delta$ sets is a
$G_\delta$.

*From the cone to the base.* Restrict a $G_\delta$ representation of
the diagonal of the cone to the square of the height-one copy of $X$. $\blacksquare$
