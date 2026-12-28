---
name: Small diagonals of uniform-height cones
kind: transfer
operator: uniform-cone
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
  - [~result.small-diagonal, arg1.t1]
  - [~arg1.small-diagonal, ~arg1.t1, result.small-diagonal]
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.UniformCone.smallDiagonal_iff.mp h).1,
  fun h ↦ (TopologyByExample.UniformCone.smallDiagonal_iff.mp h).2,
  fun h k ↦ TopologyByExample.UniformCone.smallDiagonal_iff.mpr ⟨h, k⟩⟩
status: lean
lean: TopologyByExample.UniformCone.smallDiagonal_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) on $X$ has a
[small diagonal](../properties/small-diagonal.md) if and only if
$X$ is [T₁](../properties/t1.md) and has a small diagonal.

## Proof

For $X=\varnothing$ the cone consists of the vertex alone.
Otherwise, deleting the vertex leaves $X\times(0,1]$.
The interval is uncountable and has a $G_\delta$ diagonal, hence
[a small diagonal](gdelta-diagonal-implies-small-diagonal.md).
By the [product criterion](small-diagonal-binary-products.md),
the deleted cone has a small diagonal precisely under the two
stated conditions.

The vertex is the zero set of the continuous height function, hence
a closed $G_\delta$. The small diagonal property therefore passes
[back to the cone](small-diagonal-closed-gdelta-pieces.md), and
[restriction to subspaces](small-diagonal-injections.md) gives the
other direction. $\blacksquare$
