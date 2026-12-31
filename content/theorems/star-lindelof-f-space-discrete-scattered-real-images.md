---
name: Real images of σ-discrete or scattered star-Lindelöf F-spaces
kind: general
concerns:
  properties: [f-space, star-lindelof, k1-space, core-compact, locally-sigma-compact, sigma-discrete, scattered, functionally-countable]
status: lean
lean: TopologyByExample.FSpace.functionallyCountable_of_sigmaDiscrete_or_scattered_starLindelof
---
## Statement

Suppose a [star-Lindelöf](../properties/star-lindelof.md)
[F-space](../properties/f-space.md) is
[σ-discrete](../properties/sigma-discrete.md) or
[scattered](../properties/scattered.md). If it is a
[$k_1$-space](../properties/k1-space.md), or if it is both
[core-compact](../properties/core-compact.md) and
[locally σ-compact](../properties/locally-sigma-compact.md),
it is [functionally countable](../properties/functionally-countable.md).

## Proof

Under these hypotheses all
[cozero sets are closed](f-space-discrete-or-scattered-closed-cozeros.md).
Thus the fibres of each continuous real function form a disjoint
open cover. Taking the star of a subfamily adds no points to its
union, so [only countably many fibres are nonempty](closed-cozeros-star-lindelof-countable-images.md).
$\blacksquare$
