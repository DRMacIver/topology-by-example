---
name: Complex projective plane with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ComplexPlaneWitnesses.PlaneStick
  module: TopologyByExample.Spaces.CWComplexPlaneWitnesses
forms:
  subject: the complex projective plane with an attached interval
---
## Definition

Choose a vertex in a finite CW structure on the
[complex projective plane](../complex-projective-plane/index.md).
Identify it with one endpoint of a closed interval, using the quotient topology.

## Description

Contracting the interval to the vertex gives a deformation retraction onto
the plane. Every continuous self-map [has a fixed point](fixed-point-property.md), but the space is
[not homogeneous](homogeneous.md).
