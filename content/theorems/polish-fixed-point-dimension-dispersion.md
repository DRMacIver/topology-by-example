---
name: Countable dispersion in locally connected Polish fixed-point spaces of dimension at most one
kind: implication
hypotheses: [completely-metrizable, separable, locally-connected, fixed-point-property, dim-at-most-one]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.FixedPointProperty.cds_of_dimAtMostOne
---
## Statement

A [locally connected](../properties/locally-connected.md)
[Polish space](../properties/polish.md) with the
[fixed-point property](../properties/fixed-point-property.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

An embedded circle would be a retract by
[circle extension](circle-extension-dimension-one.md).
Composing a retraction with a half-turn of the circle would give a
self-map without a fixed point. Thus there is [no circle](dimension-one-fixed-point-no-circle.md).

The space is nonempty and connected, since otherwise the identity
on the empty space or a map exchanging the sides of a separation
would have no fixed point. It is
[locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md),
so [dispersion by unique arcs](no-circle-countable-dispersion.md)
applies. $\blacksquare$
