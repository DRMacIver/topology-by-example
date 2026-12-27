---
name: Rays over the finite projective plane
construction: {operator: ray-resolution, args: [antipodal-sign-triples]}
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.ProjectiveRays.pathConnected
    lean_proof: TopologyByExample.ProjectiveRays.pathConnected.nonempty
lean:
  type: TopologyByExample.ProjectiveRays
  module: TopologyByExample.Spaces.ProjectiveRays
forms:
  subject: the space of rays over the finite projective plane
---
## Definition

Take the [ray space](../../operators/ray-resolution.md) of the
[antipodal quotient of the nonzero sign triples](../antipodal-sign-triples/index.md).
Each pair of opposite triples labels one positive real ray.
A basic neighbourhood of a point contains an open interval around
it on its own ray and initial segments of a common positive length
on the rays strictly above it in the specialisation order.

## Description

The [fundamental group](results/fundamental-group.md) is cyclic
of order two at every point. The [torsion in integral homology](../antipodal-sign-triples/torsion-free-homology.md)
also [passes to the ray space](../../theorems/ray-space-homology.md),
since the label space is [finite](../antipodal-sign-triples/finite.md),
hence [Alexandrov](../../theorems/finite-implies-alexandrov.md),
and [$T_0$](../antipodal-sign-triples/t0.md).

The space is [$T_1$](../../theorems/ray-space-t1.md),
[locally compact](../../theorems/ray-space-local-compactness.md),
[locally arc connected and locally contractible](../../theorems/ray-space-local-bases.md).
The finite $T_0$ label space is [scattered](../../theorems/finite-t0-implies-scattered.md),
so the ray space is a [$k_3$-space](../../theorems/ray-space-k3.md).
Deleting all points of rational height gives a
[countable dispersion set](../../theorems/ray-space-dispersion.md).

The label space [fails $T_1$](../antipodal-sign-triples/t1.md)
and is $T_0$, so it [fails $R_0$](../../theorems/r0-t0-implies-t1.md).
Consequently the ray space is [non-Hausdorff and infinite-dimensional](../../theorems/ray-space-separation.md).
