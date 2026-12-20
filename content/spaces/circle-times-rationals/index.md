---
name: Product of the circle and the rationals
construction:
  operator: product
  args: [circle, rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "Circle × ℚ"
  module: TopologyByExample.Theorems.DispersionCosetsIff
forms:
  subject: the product of the circle and the rationals
---
## Definition

Give $S^1\times\mathbb Q$ the [product topology](../../operators/product.md)
of the [circle](../circle/index.md) and the [rationals](../rationals/index.md).

## Description

The [product classification](../../theorems/dispersion-group-products.md)
shows that this is a first countable Hausdorff topological group with a
countable dispersion set and an infinite fundamental group.

Its path components are the circles $S^1\times\{q\}$.
Indeed, the circle is path connected and the rationals are
[totally path disconnected](../../theorems/countable-t1-implies-totally-path-disconnected.md).
None of these circles is open since
[no rational is isolated](../rationals/has-isolated-point.md).
Failure of openness of the path components
[characterises this product](../../theorems/dispersion-group-rationals-characterisation.md)
among the groups above.
