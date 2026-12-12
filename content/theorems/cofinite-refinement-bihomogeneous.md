---
name: Cofinite refinement preserves bihomogeneity
kind: transfer
operator: cofinite-refinement
rule: all-implies
property: bihomogeneous
status: lean
lean: TopologyByExample.CofiniteRefinement.bihomogeneousSpace
---
## Statement

If $X$ is [bihomogeneous](../properties/bihomogeneous.md), its [cofinite
refinement](../operators/cofinite-refinement.md) $R(X)$ is bihomogeneous.

## Proof

A homeomorphism interchanging any prescribed pair of points of $X$ still interchanges
them in the refinement. $\blacksquare$
