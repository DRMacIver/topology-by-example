---
name: 'Fixed points when all but countably many vertical sections are countable'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.PlanarLipschitz.property_of_sections
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement.
Suppose there is a countable $S\subseteq\mathbb R$ such that
$\{z\in K:\operatorname{Re}z=t\}$ is countable for every
$t\notin S$. Then $K$ has the
[fixed point property](../properties/fixed-point-property.md).

## Proof

The real and imaginary parts separate points and give a
[countable dispersion set](dispersion-by-coordinate-sections.md).
This suffices by the [dispersion criterion](planar-fixed-by-dispersion.md).
$\blacksquare$
