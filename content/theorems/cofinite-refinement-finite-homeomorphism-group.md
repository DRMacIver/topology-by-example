---
name: Finiteness of the homeomorphism group of a cofinite refinement
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.finite-homeomorphism-group, arg1.finite-homeomorphism-group]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectFiniteHomeomorphismGroup
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ has a [finite
homeomorphism group](../properties/finite-homeomorphism-group.md), then so does $X$.

## Proof

The homeomorphism group of $X$ embeds in the finite group of homeomorphisms of the
refinement. $\blacksquare$
