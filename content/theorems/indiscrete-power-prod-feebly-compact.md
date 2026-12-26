---
name: Feeble compactness and the power-continuum indiscrete product
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: feebly-compact
status: lean
lean: TopologyByExample.IndiscreteProd.feeblyCompact_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) of $X$ is
[feebly compact](../properties/feebly-compact.md) if and only if $X$ is feebly compact.

## Proof

The first projection is onto because the indiscrete factor is nonempty.
Every open set in the product is a union of rectangles with the full indiscrete factor,
hence is an inverse image of an open set in $X$.
Apply the [theorem on inducing surjections](feebly-compact-inducing-surjections.md). $\blacksquare$
