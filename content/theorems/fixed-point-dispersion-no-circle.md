---
name: Countable dispersion excludes circles in locally connected completely metrizable fixed-point spaces
kind: general
concerns: {properties: [completely-metrizable, locally-connected, fixed-point-property, has-countable-dispersion-set], spaces: [circle]}
status: lean
lean: TopologyByExample.FixedPointProperty.noSimpleClosedCurve_of_cds
---
## Statement

A [locally connected](../properties/locally-connected.md)
[completely metrizable](../properties/completely-metrizable.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and the [fixed-point property](../properties/fixed-point-property.md)
contains no copy of the [circle](../spaces/circle/index.md).

## Proof

Suppose a circle were present. Choose two distinct points of the
circle outside the countable dispersion set. They can be joined
within the circle after deleting any single point of the dispersion
set, since a punctured circle is homeomorphic to the real line.
This contradicts [separation by a single point](fixed-point-dispersion-separates.md).
$\blacksquare$
