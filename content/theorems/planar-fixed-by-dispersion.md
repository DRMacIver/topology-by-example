---
name: 'A countable dispersion set gives fixed points on a nonseparating plane continuum'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.PlanarLipschitz.property_of_dispersion
---
## Statement

Every nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has the [fixed point property](../properties/fixed-point-property.md).

## Proof

Countable dispersion implies the [Suslinian condition](planar-suslinian-by-dispersion.md).
Apply the [fixed point theorem for Suslinian plane continua](planar-suslinian-fixed-point.md).
$\blacksquare$
