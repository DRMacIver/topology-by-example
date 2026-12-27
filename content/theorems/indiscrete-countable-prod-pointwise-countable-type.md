---
name: Pointwise countable type and the countable indiscrete product
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: pointwise-countable-type
status: lean
lean: TopologyByExample.IndiscreteProd.pointwiseCountableType_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) of $X$ is
[of pointwise countable type](../properties/pointwise-countable-type.md) if and only if $X$ is.

## Proof

The first projection is onto because the indiscrete factor is nonempty.
Every open set in the product is a union of rectangles with the full indiscrete factor,
hence is an inverse image of an open set in $X$.
Apply the [theorem on inducing surjections](pointwise-countable-type-inducing-surjections.md). $\blacksquare$
