---
name: Product of the two-sphere and the three-sphere with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SphereManifolds.ThreeSphere.Stick"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the product of the two-sphere and the three-sphere with an attached interval
---
## Definition

Identify a point of the [product of the two-sphere and the three-sphere](../sphere-cross-three-sphere/index.md)
with one endpoint of a closed unit interval, using the quotient topology.

## Description

The product is a deformation retract. The attachment point is
[fixed by every homeomorphism](homeomorphism-fixed-point-property.md),
although a [continuous self-map can be fixed-point-free](fixed-point-property.md).
