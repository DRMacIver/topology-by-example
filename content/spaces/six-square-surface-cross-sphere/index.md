---
name: Product of the six-square surface and the two-sphere
construction:
  operator: product
  args: [six-square-surface, sphere]
lean:
  type: "TopologyByExample.CWSurface.Space false × (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)"
  module: TopologyByExample.Spaces.CWSurfaceProducts
forms:
  subject: the product of the six-square surface and the two-sphere
---
## Definition

Give the Cartesian product of the [six-square surface](../six-square-surface/index.md)
and the [two-sphere](../sphere/index.md) the product topology.

## Description

The product has [Euler characteristic](euler-characteristic-zero.md) $-4$.
The [antipodal map](../sphere/homeomorphism-fixed-point-property.md)
on the second coordinate gives a fixed-point-free homeomorphism.
