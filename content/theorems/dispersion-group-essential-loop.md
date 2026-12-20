---
name: An essential loop forces an infinite fundamental group under countable dispersion
kind: general
concerns:
  properties: [admits-topological-group-structure, has-countable-dispersion-set, t2, finite-fundamental-group]
  spaces: [circle]
status: lean
lean: TopologyByExample.DispersionCosets.hasLoop_iff
---
## Statement

In a Hausdorff [topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md),
a fundamental group is nontrivial somewhere if and only if a
[fundamental group is infinite](../properties/finite-fundamental-group.md)
somewhere.

## Proof

*From nontriviality to infinitude.* An essential loop forces the identity path component to be a
[circle](curve-group-circle-components.md). It is a closed first-countable
subgroup of [countable index](dispersion-group-countable-quotient.md),
so [splits off as a topological factor](countable-index-closed-subgroup-product.md).
The [fundamental group of the circle](../spaces/circle/finite-fundamental-group.md) is infinite and is a
[factor of the fundamental group of the product](product-finite-fundamental-group.md).

*From infinitude to nontriviality.* An infinite group is nontrivial. $\blacksquare$
