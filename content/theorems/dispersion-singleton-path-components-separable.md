---
name: Separability from countable dispersion and countably many singleton path components
kind: general
concerns: {properties: [r0, has-countable-dispersion-set, path-connected, separable]}
status: lean
lean: TopologyByExample.DispersionPathDensity.separable_of_singletons
---
## Statement

An [R₀](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
and at most countably many singleton path components is
[separable](../properties/separable.md).

## Proof

Let $D$ be a countable dispersion set. Every point in a path component
with at least two points is a [limit of a sequence from $D$](dispersion-path-sequential-density.md).
Adjoining the singleton path components to $D$ therefore gives a countable
dense set. $\blacksquare$
