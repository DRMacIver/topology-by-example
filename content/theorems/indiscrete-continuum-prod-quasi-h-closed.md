---
name: Quasi-H-closedness and the continuum indiscrete product
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: quasi-h-closed
status: lean
lean: TopologyByExample.IndiscreteProd.quasiHClosed_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) of $X$ is
[quasi-H-closed](../properties/quasi-h-closed.md) if and only if $X$ is quasi-H-closed.

## Proof

The first projection is onto because the indiscrete factor is nonempty.
Every open set in the product is a union of rectangles with the full indiscrete factor,
hence is an inverse image of an open set in $X$.
Apply the [theorem on inducing surjections](quasi-h-closed-inducing-surjections.md). $\blacksquare$
