---
name: Metrizable strongly locally homogeneous cut-point spaces
kind: characterisation
hypotheses: [metrizable, strongly-locally-homogeneous, cut-point-space]
spaces: [real-line]
status: lean
lean: TopologyByExample.HomeoGroups.realLine_of_metrizable_slh_cutPoint
---
## Statement

Every [metrizable](../properties/metrizable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[cut-point space](../properties/cut-point-space.md) is homeomorphic to the
[real line](../spaces/real-line/index.md).

## Proof

The space is connected and [linearly orderable](t1-slh-cut-point-space-implies-linearly-orderable.md),
hence [locally compact](connected-linearly-orderable-implies-locally-compact.md).
It follows that the space is
[$\sigma$-compact](connected-locally-compact-metrizable-implies-sigma-compact.md)
and therefore [separable](sigma-compact-submetrizable-implies-separable.md).
Its [open orbits](slh-implies-open-orbits.md) give
[homogeneity](open-orbits-connected-implies-homogeneous.md).
The [classification of nontrivial connected separable homogeneous ordered spaces](connected-separable-lots-homogeneous-nontrivial-characterisation.md)
now gives the real line. $\blacksquare$
