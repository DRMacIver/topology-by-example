---
name: The fundamental group of the projective rays is cyclic of order two
status: lean
lean: TopologyByExample.ProjectiveRays.fundamentalGroup
order: 1
---
## Statement

At every point of the [rays over the finite projective plane](../index.md)
the [fundamental group](../../../glossary/fundamental-group.md)
is isomorphic to $\mathbb Z/2\mathbb Z$.

## Proof

The [finite](../../antipodal-sign-triples/finite.md)
[$T_0$](../../antipodal-sign-triples/t0.md) label space is
[Alexandrov](../../../theorems/finite-implies-alexandrov.md).
Thus the ray projection [lifts maps relative to closed subsets](../../../theorems/ray-space-lifting.md)
and [induces an isomorphism on fundamental groups](../../../theorems/relative-metrizable-lifting-homotopy.md)
at each point. The group at the corresponding label is
[cyclic of order two](../../antipodal-sign-triples/results/fundamental-group.md).
$\blacksquare$
