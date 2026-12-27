---
name: 'Bases in the double-power-continuum single-point indiscrete blow-up'
kind: transfer
operator: single-point-super-blowup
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
lean: TopologyByExample.BasisMultiplicity.single_by
---
## Statement

A space $X$ and its [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md)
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

The retraction identifying the duplicates with the original point
is surjective and induces the topology of the blow-up. This also
holds for the empty space, where the retraction is the unique map
from the empty space to itself. Apply the [inducing map criterion](inducing-base-equivalence.md). $\blacksquare$
