---
name: A contractible curve has a homeomorphism orbit that is not open
kind: implication
hypotheses: [compact, metrizable, nondegenerate, contractible, dim-at-most-one]
conclusion: ~open-orbits
status: lean
lean: TopologyByExample.Dendroids.contractible_not_openOrbits
---
## Statement

A nondegenerate [compact](../properties/compact.md) metrizable
[contractible](../properties/contractible.md) space of
[dimension at most one](../properties/dim-at-most-one.md) cannot
have [open orbits](../properties/open-orbits.md).

## Proof

Such a space is a [dendroid](contractible-curve-dendroid.md), and
every dendroid has [an orbit that is not open](dendroid-orbits.md).
$\blacksquare$
