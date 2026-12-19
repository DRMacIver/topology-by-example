---
name: Strong two-homogeneity from separability and local motions
kind: implication
hypotheses: [connected, t1, separable, strongly-locally-homogeneous]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_separable_slh
---
## Statement

Every [connected](../properties/connected.md)
[separable](../properties/separable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_1$](../properties/t1.md) space is
[strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

The [connected puncture argument](connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md)
settles the case in which the space is not a cut-point space.
A cut-point space under these hypotheses is
[homeomorphic to the real line](separable-t1-slh-cut-point-space-characterisation.md).
[Affine maps of the line](../spaces/real-line/strongly-2-homogeneous.md)
can take any ordered pair of distinct points to any other. $\blacksquare$
