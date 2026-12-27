---
name: Homotopy equivalent closed manifolds have the same dimension
kind: general
concerns: {properties: [compact, topological-manifold]}
status: lean
lean: TopologyByExample.LocalModels.dimension_eq_of_homotopyEquiv
---
## Statement

Let $X,Y$ be nonempty compact Hausdorff spaces locally
homeomorphic to $\mathbb R^d$ and $\mathbb R^k$ respectively,
where $d,k\ge2$. If $X$ and $Y$ are homotopy equivalent, then
$d=k$.

## Proof

A homotopy equivalence and its homotopy inverse give
[homotopy domination](manifold-dimension-domination.md) in each
direction, hence $d\le k$ and $k\le d$. $\blacksquare$
