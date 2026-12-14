---
name: Real projective plane with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RP2Stick
  module: TopologyByExample.Spaces.CWThetaProductsSurface
forms:
  subject: the real projective plane with an attached interval
---
## Definition

Identify one endpoint of a closed interval with a point of the
[real projective plane](../real-projective-plane/index.md) and give the union the quotient topology.
The real projective plane is [bihomogeneous](../real-projective-plane/bihomogeneous.md), hence
[homogeneous](../../theorems/bihomogeneous-implies-homogeneous.md), so up to homeomorphism
the space does not depend on the point chosen.

## Description

Collapsing the interval gives a deformation retraction onto the real projective plane.
The attached interval makes the space [inhomogeneous](homogeneous.md),
but there are still [only finitely many orbits](finitely-many-orbits.md)
under the homeomorphism group.
