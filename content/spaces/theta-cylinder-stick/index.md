---
name: Cylinder on the theta graph with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GraphStick.Cylinder
  module: TopologyByExample.Spaces.CWThetaProductsStick
forms:
  subject: the cylinder on the theta graph with an attached interval
---
## Definition

Choose a vertex of a finite CW structure on the [cylinder on the theta graph](../theta-cylinder/index.md).
Attach one endpoint of a closed interval to this vertex and give the union the
quotient topology.

## Description

The attachment leaves the homotopy type of the product unchanged. The
resulting space admits a [fixed-point-free continuous map](fixed-point-property.md),
but [every homeomorphism fixes the point of attachment](homeomorphism-fixed-point-property.md).
