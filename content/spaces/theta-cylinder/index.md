---
name: Cylinder on the theta graph
construction:
  operator: product
  args: [theta-graph, unit-interval]
lean:
  type: TopologyByExample.ThetaGraph × unitInterval
  module: TopologyByExample.Spaces.CWThetaProductsCircle
forms:
  subject: the cylinder on the theta graph
---
## Definition

The **cylinder on the theta graph** is the product of the [theta graph](../theta-graph/index.md)
and the [unit interval](../unit-interval/index.md).

## Description

The cylinder consists of three squares with their left sides identified and
their right sides identified. Contracting the interval factor leaves the
theta graph, so the cylinder has the same
[nonabelian fundamental group](../theta-graph/abelian-fundamental-group.md).
A [fixed-point-free homeomorphism of the theta graph](../theta-graph/homeomorphism-fixed-point-property.md)
acts without fixed points on the cylinder by leaving the interval coordinate
alone. The cylinder is [not homogeneous](homogeneous.md).
