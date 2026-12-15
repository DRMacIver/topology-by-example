---
name: Sphere with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SphereStick
  module: TopologyByExample.Spaces.CWThetaProductsSurface
forms:
  subject: the sphere with an attached interval
---
## Definition

Identify one endpoint of a closed interval with a point of the
[sphere](../sphere/index.md) and give the union the quotient topology.

## Description

Collapsing the interval gives a deformation retraction onto the sphere.
The attached interval makes the space [inhomogeneous](homogeneous.md),
but there are still [only finitely many orbits](finitely-many-orbits.md)
under the homeomorphism group.
