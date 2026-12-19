---
name: A dimension bound from the fixed-point property and countable dispersion
kind: implication
hypotheses: [completely-metrizable, locally-connected, fixed-point-property, has-countable-dispersion-set]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.FixedPointProperty.dimAtMostOne_of_cds
---
## Statement

A [locally connected](../properties/locally-connected.md)
[completely metrizable](../properties/completely-metrizable.md)
space with the [fixed-point property](../properties/fixed-point-property.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

The space is [contractible](fixed-point-dispersion-contractible.md),
hence path connected. It follows that it is
[separable](dispersion-path-connected-separable.md), so the
[dimension bound for contractible Polish spaces](polish-locally-connected-contractible-dispersion-dimension.md)
applies. $\blacksquare$
