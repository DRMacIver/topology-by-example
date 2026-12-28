---
name: 'Bases in the double-power-continuum indiscrete product'
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.point-countable-base, arg1.point-countable-base]
  - [~arg1.point-countable-base, result.point-countable-base]
  - [~result.point-finite-base, arg1.point-finite-base]
  - [~arg1.point-finite-base, result.point-finite-base]
  - [~result.locally-countable-base, arg1.locally-countable-base]
  - [~arg1.locally-countable-base, result.locally-countable-base]
  - [~result.locally-finite-base, arg1.locally-finite-base]
  - [~arg1.locally-finite-base, result.locally-finite-base]
  - [~result.sigma-discrete-base, arg1.sigma-discrete-base]
  - [~arg1.sigma-discrete-base, result.sigma-discrete-base]
  - [~result.sigma-disjoint-base, arg1.sigma-disjoint-base]
  - [~arg1.sigma-disjoint-base, result.sigma-disjoint-base]
  - [~result.sigma-point-finite-base, arg1.sigma-point-finite-base]
  - [~arg1.sigma-point-finite-base, result.sigma-point-finite-base]
  - [~result.sigma-locally-countable-base, arg1.sigma-locally-countable-base]
  - [~arg1.sigma-locally-countable-base, result.sigma-locally-countable-base]
status: lean
lean: TopologyByExample.BasisMultiplicity.indiscrete_prod
---
## Statement

A space $X$ and its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md)
agree on the existence of
[point-countable](../properties/point-countable-base.md),
[point-finite](../properties/point-finite-base.md),
[locally countable](../properties/locally-countable-base.md),
[locally finite](../properties/locally-finite-base.md),
[σ-discrete](../properties/sigma-discrete-base.md),
[σ-disjoint](../properties/sigma-disjoint-base.md),
[σ-point-finite](../properties/sigma-point-finite-base.md)
and [σ-locally countable](../properties/sigma-locally-countable-base.md)
bases.

## Proof

Projection onto $X$ is surjective. The other factor is indiscrete,
so every open set of the product is the inverse image of an open
subset of $X$. Apply the [inducing map criterion](inducing-base-equivalence.md). $\blacksquare$
