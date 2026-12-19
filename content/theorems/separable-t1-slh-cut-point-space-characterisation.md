---
name: Separable strongly locally homogeneous cut-point spaces
kind: characterisation
hypotheses: [t1, separable, strongly-locally-homogeneous, cut-point-space]
spaces: [real-line]
status: lean
lean: TopologyByExample.HomeoGroups.realLine_of_separable_slh_cutPoint
---
## Statement

Every [separable](../properties/separable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_1$](../properties/t1.md) [cut-point space](../properties/cut-point-space.md)
is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

The space is [linearly orderable](t1-slh-cut-point-space-implies-linearly-orderable.md).
Its [orbits are open](slh-implies-open-orbits.md), so connectedness implies
[homogeneity](open-orbits-connected-implies-homogeneous.md).
Having a cut point excludes a singleton. The
[characterisation of the real line](connected-separable-lots-homogeneous-nontrivial-characterisation.md)
therefore applies. $\blacksquare$
