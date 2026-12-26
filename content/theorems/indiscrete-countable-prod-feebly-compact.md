---
name: Feeble compactness and the countable indiscrete product
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: feebly-compact
status: lean
lean: TopologyByExample.IndiscreteProd.feeblyCompact_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) of $X$ is
[feebly compact](../properties/feebly-compact.md) if and only if $X$ is feebly compact.

## Proof

The first projection is onto because the indiscrete factor is nonempty.
Every open set in the product is a union of rectangles with the full indiscrete factor,
hence is an inverse image of an open set in $X$.
Apply the [theorem on inducing surjections](feebly-compact-inducing-surjections.md). $\blacksquare$
