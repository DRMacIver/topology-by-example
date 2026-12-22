---
name: Homogeneous strongly locally homogeneous R₀ spaces failing R₁ are sums of hyperconnected spaces
kind: general
concerns:
  properties: [homogeneous, strongly-locally-homogeneous, r0, r1, open-components, hyperconnected]
status: lean
lean: TopologyByExample.StrongLocalComponents.components
---
## Statement

In a [homogeneous](../properties/homogeneous.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[R₀](../properties/r0.md) space failing [R₁](../properties/r1.md),
every connected component is [open](../properties/open-components.md)
and [hyperconnected](../properties/hyperconnected.md).

## Proof

Failure of R₁ gives distinguishable points with no disjoint neighbourhoods.
Their [component is clopen and hyperconnected](strong-local-separation-component.md).
For any $x$, choose a homeomorphism sending one of these points to $x$.
It takes their component onto the component of $x$, preserving openness
and hyperconnectedness. $\blacksquare$
