---
name: Cofinite refinement preserves homogeneity
kind: transfer
operator: cofinite-refinement
rule: all-implies
property: homogeneous
status: lean
lean: TopologyByExample.CofiniteRefinement.homogeneousSpace
---
## Statement

If $X$ is [homogeneous](../properties/homogeneous.md), its [cofinite
refinement](../operators/cofinite-refinement.md) $R(X)$ is homogeneous.

## Proof

A homeomorphism of $X$ carrying one given point to another acts on the refinement by
the same permutation. $\blacksquare$
