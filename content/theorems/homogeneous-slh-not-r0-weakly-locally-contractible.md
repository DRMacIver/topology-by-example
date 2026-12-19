---
name: Weak local contractibility from homogeneity and strong local homogeneity outside R₀
kind: implication
hypotheses: [homogeneous, strongly-locally-homogeneous, ~r0]
conclusion: weakly-locally-contractible
status: lean
lean: TopologyByExample.StrongLocalCones.weakLocalContractible
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space that fails [$R_0$](../properties/r0.md) is
[weakly locally contractible](../properties/weakly-locally-contractible.md).

## Proof

Each point has a [neighbourhood with a focal point](homogeneous-slh-compact-contractible-cones.md).
This neighbourhood [contracts](has-focal-point-implies-contractible.md)
to its focal point. $\blacksquare$
