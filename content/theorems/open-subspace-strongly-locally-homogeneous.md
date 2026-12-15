---
name: Strong local homogeneity passes to open subspaces
kind: general
concerns:
  properties: [strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.HomeoGroups.slh_open
---
## Statement

Every open subspace of a [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space is strongly locally homogeneous.

## Proof

Let $S$ be open in $X$. Every open subset of $S$ is open in $X$, so
it is a union of basic open sets $U$ on which the homeomorphisms of
$X$ fixing $X\setminus U$ pointwise act transitively. These
homeomorphisms fix $X\setminus S$ pointwise and therefore restrict to
homeomorphisms of $S$ with the required property. $\blacksquare$
