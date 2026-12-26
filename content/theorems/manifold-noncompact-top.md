---
name: Vanishing top homology of noncompact connected manifolds
kind: general
concerns: {properties: [topological-manifold, connected, compact]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.noncompact_top
---
## Statement

Suppose $X$ is noncompact, connected, Hausdorff and locally homeomorphic
to $\mathbb R^d$ with $d\ge 2$. For every field $F$, $H_d(X;F)=0$.

## Proof

Each cycle has compact support, so it misses a point of $X$. Its class
[therefore vanishes](manifold-top-at-one-point.md). $\blacksquare$
