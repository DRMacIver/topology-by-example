---
name: 'Sigma-finite length gives fixed points on nonseparating plane continua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.property_of_countable_length_cover
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement.
If $K$ is covered by a sequence of sets of finite one-dimensional
Hausdorff measure, then $K$ has the
[fixed point property](../properties/fixed-point-property.md).

## Proof

Such a cover gives the [Suslinian condition](planar-suslinian-by-length.md).
Apply the [fixed point theorem for Suslinian plane continua](planar-suslinian-fixed-point.md).
$\blacksquare$
