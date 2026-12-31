---
name: Separating closed points by their smallest clopen neighbourhoods
kind: general
concerns:
  properties: [pseudonormal, sigma-discrete, f-space, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_compact_closed_nhds
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[σ-discrete](../properties/sigma-discrete.md) and an
[$F$-space](../properties/f-space.md).
If every closed point has a compact closed neighbourhood, $X$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $D$ be closed and discrete. For each $x\in D$ the singleton
$\{x\}$ is closed in $D$ and hence in $X$. Therefore $x$ has
[arbitrarily small compact clopen neighbourhoods](compact-clopen-neighbourhoods-sigma-discrete.md)
and so a [smallest clopen neighbourhood](least-clopen-neighbourhood-sigma-discrete-f-space.md)
$W_x$.

Given distinct $x,y\in D$, choose a clopen neighbourhood $H$ of $x$
inside $X\setminus\{y\}$. Then $W_x\subseteq H$ and
$W_y\subseteq X\setminus H$. Thus the $W_x$ are pairwise disjoint.
$\blacksquare$
