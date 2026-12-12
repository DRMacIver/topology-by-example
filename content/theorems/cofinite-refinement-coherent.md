---
name: Coherence of the cofinite refinement implies coherence of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.coherent, arg1.coherent]
status: lean
lean: TopologyByExample.CofiniteRefinement.coherentSpace_of_refinement
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[coherent](../properties/coherent.md), then $X$ is coherent.

## Proof

Every subset of $R(X)$ is saturated since the space is
[T₁](cofinite-refinement-t1.md). As the [compact sets](cofinite-refinement-compact.md)
are unchanged, coherence of $R(X)$ is equivalent to compactness of the intersection of
any two compact subsets of $X$. In particular this holds for compact saturated sets.
$\blacksquare$
