---
name: A large indiscrete space times a path connected space is injectively path connected
kind: transfer
operator: product
clauses:
  - [~arg2.path-connected, ~arg1.indiscrete, arg1.cardinality-less-than-c, result.injectively-path-connected]
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_indiscrete_prod_of_not_small
lean_proof: |
  fun _ _ ↦ by
    by_cases h : Cardinal.mk X < Cardinal.continuum
    · exact Or.inl h
    · exact Or.inr (TopologyByExample.injectivelyPathConnectedSpace_indiscrete_prod_of_not_small h)
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) with cardinality at least
the continuum and $Y$ is [path connected](../properties/path-connected.md),
then $X\times Y$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

By the [product theorem with a large indiscrete second factor](product-path-connected-large-indiscrete.md),
$Y\times X$ is injectively path connected. Interchanging coordinates is a homeomorphism,
so $X\times Y$ is injectively path connected. $\blacksquare$
