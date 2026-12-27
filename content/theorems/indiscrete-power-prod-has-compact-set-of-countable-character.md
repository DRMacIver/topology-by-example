---
name: Nonempty compact sets of countable character and the power-continuum indiscrete product
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.IndiscreteProd.compactCountableCharacter_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) of $X$ has
[a nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md) if and only if $X$ does.

## Proof

The first projection is onto because the indiscrete factor is nonempty.
Every open set in the product is a union of rectangles with the full indiscrete factor,
hence is an inverse image of an open set in $X$.
Apply the [theorem on inducing surjections](has-compact-set-of-countable-character-inducing-surjections.md). $\blacksquare$
