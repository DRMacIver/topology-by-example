---
name: Product of the cyclic three-torus bundle and the two-sphere
construction:
  operator: product
  args: [cyclic-three-torus-bundle, sphere]
lean:
  type: "TopologyByExample.CWFlat.Space × (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)"
  module: TopologyByExample.Spaces.CWFlatProducts
forms:
  subject: the product of the cyclic three-torus bundle and the two-sphere
---
## Definition

Give the Cartesian product of the [cyclic three-torus bundle](../cyclic-three-torus-bundle/index.md)
and the [two-sphere](../sphere/index.md) the product topology.

## Description

The product has [Euler characteristic](euler-characteristic-zero.md) $0$.
The [antipodal map](../sphere/homeomorphism-fixed-point-property.md)
on the second coordinate gives a fixed-point-free homeomorphism.
