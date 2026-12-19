---
name: A connected strongly locally homogeneous R₀ space failing R₁ is hyperconnected
kind: implication
hypotheses: [r0, strongly-locally-homogeneous, connected, ~r1]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.StrongLocalSeparation.hyperconnected
---
## Statement

A [connected](../properties/connected.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[R₀](../properties/r0.md) space that fails [R₁](../properties/r1.md)
is [hyperconnected](../properties/hyperconnected.md).

## Proof

Failure of R₁ gives two distinguishable points with no disjoint open
neighbourhoods. Their [component is hyperconnected](strong-local-separation-component.md),
and by connectedness it is the whole space. $\blacksquare$
