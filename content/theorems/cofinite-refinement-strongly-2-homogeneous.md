---
name: Cofinite refinement preserves strong 2-homogeneity
kind: transfer
operator: cofinite-refinement
rule: all-implies
property: strongly-2-homogeneous
status: lean
lean: TopologyByExample.CofiniteRefinement.stronglyTwoHomogeneousSpace
---
## Statement

If $X$ is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md), its
[cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is strongly
2-homogeneous.

## Proof

Choose a homeomorphism carrying one ordered pair of distinct points to the other in
$X$. The same map is a homeomorphism of $R(X)$. $\blacksquare$
