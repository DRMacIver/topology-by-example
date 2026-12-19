---
name: Contractible normal Hausdorff spaces of dimension at most one contain no circle
kind: general
concerns: {properties: [normal, t2, contractible, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.DendriteTheory.noSimpleClosedCurve_of_contractible_dimAtMostOne
---
## Statement

A [contractible](../properties/contractible.md)
[normal](../properties/normal.md) [Hausdorff](../properties/t2.md)
space of [dimension at most one](../properties/dim-at-most-one.md)
contains no [circle](../spaces/circle/index.md).

## Proof

An embedding of a circle has compact and hence closed image.
By [circle extension](circle-extension-dimension-one.md) the inverse
parametrisation extends over the whole space. Restricting a contraction
to the embedded circle and composing with this extension would contract
the circle in itself, contrary to $\pi_1(S^1)\cong\mathbb Z$.
$\blacksquare$
