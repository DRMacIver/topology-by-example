---
name: Uniform-height cones are injectively path connected
kind: transfer
operator: uniform-cone
clauses:
  - [result.injectively-path-connected]
status: lean
lean: TopologyByExample.UniformCone.injectivelyPathConnectedSpace_any
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ over any space $X$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every spine $t \mapsto (x, t)$ (with $0 \mapsto v$) is continuous and injective. Any positive-height point is joined to the apex by a rescaled radial segment. Two points $(x, s)$ and $(x, t)$ on the same spine with $s \ne t$ are joined by the linear vertical segment between them. Two points $(x, s)$ and $(y, t)$ with $x \ne y$ are joined by descending along the spine of $x$ to the apex and ascending along the spine of $y$, which is injective because the two spines meet only at the apex. $\blacksquare$
