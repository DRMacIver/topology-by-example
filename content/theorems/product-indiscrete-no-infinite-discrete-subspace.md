---
name: Discrete subspaces in products with an indiscrete factor
kind: transfer
operator: product
clauses:
  - [~arg1.no-infinite-discrete-subspace, ~arg2.indiscrete, result.no-infinite-discrete-subspace]
exchange: true
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.prod_indiscrete
lean_proof: "fun _ _ ↦ TopologyByExample.NoInfiniteDiscreteSubspace.prod_indiscrete (X := X) (Y := Y)"
---
## Statement

If $X$ has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
and $Y$ is [indiscrete](../properties/indiscrete.md), then neither
[product](../operators/product.md) $X\times Y$ nor $Y\times X$ has
an infinite discrete subspace.

## Proof

Consider a discrete subspace $D$ of $X\times Y$. Every open set
isolating a point of $D$ has the [form $U\times Y$](product-indiscrete-factor-open-sets.md)
with $U$ open in $X$. Thus distinct points of $D$ have distinct
first coordinates, and each such $U$ isolates the corresponding
first coordinate in the projection of $D$. That projection is
therefore finite, so $D$ is finite as well. Exchanging the factors
gives the other case. $\blacksquare$
