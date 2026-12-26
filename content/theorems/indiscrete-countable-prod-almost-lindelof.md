---
name: Almost Lindelöfness and the countable indiscrete product
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: almost-lindelof
status: lean
lean: TopologyByExample.IndiscreteProd.almostLindelof_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) of $X$ is
[almost Lindelöf](../properties/almost-lindelof.md) if and only if $X$ is almost Lindelöf.

## Proof

The first projection is onto because the indiscrete factor is nonempty.
Every open set in the product is a union of rectangles with the full indiscrete factor,
hence is an inverse image of an open set in $X$.
Apply the [theorem on inducing surjections](almost-lindelof-inducing-surjections.md). $\blacksquare$
