---
name: Homogeneous strongly locally homogeneous R₀ spaces failing R₁ are locally connected
kind: implication
hypotheses: [homogeneous, strongly-locally-homogeneous, r0, ~r1]
conclusion: locally-connected
status: lean
lean: TopologyByExample.StrongLocalComponents.locallyConnected
---
## Statement

A [homogeneous](../properties/homogeneous.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[R₀](../properties/r0.md) space failing [R₁](../properties/r1.md) is
[locally connected](../properties/locally-connected.md).

## Proof

Intersect an open neighbourhood of $x$ with the connected component of $x$.
The [component is open and hyperconnected](slh-homogeneous-hyperconnected-components.md),
so the intersection is an open neighbourhood. It is itself hyperconnected,
since two nonempty open subsets of it are open in the component and thus
meet. In particular it is connected. $\blacksquare$
