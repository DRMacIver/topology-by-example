---
name: A large indiscrete space times a locally path connected space is locally injectively path connected
kind: transfer
operator: product
clauses:
  - [~arg2.locally-path-connected, ~arg1.indiscrete, arg1.cardinality-less-than-c, result.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_of_not_small
lean_proof: |
  fun _ _ ↦ by
    by_cases h : Cardinal.mk X < Cardinal.continuum
    · exact Or.inl h
    · exact Or.inr (TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_of_not_small h)
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) with cardinality at least the continuum and $Y$ is [locally path connected](../properties/locally-path-connected.md), then $X \times Y$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Exchanging the roles of $X$ and $Y$ via the coordinate swap $X \times Y \to Y \times X$, which is a homeomorphism, reduces this to the result for [a locally path connected space times a large indiscrete space](product-locally-path-connected-large-indiscrete.md). $\blacksquare$
