---
name: Product of the circle and the discrete natural numbers
construction:
  operator: product
  args: [circle, discrete-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "Circle × ℕ"
  module: TopologyByExample.Theorems.DispersionCosetsIff
forms:
  subject: the product of the circle and the discrete natural numbers
---
## Definition

Give $S^1\times\mathbb N$ the [product topology](../../operators/product.md)
of the [circle](../circle/index.md) and the
[discrete natural numbers](../discrete-naturals/index.md).

## Description

The [product classification](../../theorems/dispersion-group-products.md)
shows that this is a first countable Hausdorff topological group with
a countable dispersion set and an infinite fundamental group.

The sets $S^1\times\{n\}$ are open path components, since the circle is
path connected and every path projects to a single natural number.
These components form an open cover without a finite subcover.
Together, noncompactness and openness of the path components
[characterise this product](../../theorems/dispersion-group-naturals-characterisation.md)
among the groups above.
