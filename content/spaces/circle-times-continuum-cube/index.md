---
name: Circle times the continuum cube
construction:
  operator: product
  args: [circle, continuum-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.Transversal.CubeExamples.CircleProduct
  module: TopologyByExample.Spaces.TransversalDowker
forms:
  subject: the product of the circle and the continuum cube
---
## Definition

Let $I=[0,1]$ and let $Q=I^I$ be the
[continuum cube](../continuum-cube/index.md). Take the
[product](../../operators/product.md) $S^1\times Q$ of the
[circle](../circle/index.md) and this cube.

## Description

The product is [compact](../../theorems/product-compact.md) and
[Hausdorff](../../theorems/product-t2.md).
Since the cube [contracts to a point](../continuum-cube/contractible.md),
the product has the homotopy type of the circle and
[shares its Euler characteristic](../../theorems/product-euler-characteristic-zero-contractible-factor.md),
which is [zero](../circle/euler-characteristic-zero.md).

The cube has $\mathfrak c$ interval factors, each with the nonempty
proper open set $[0,1/2)$. Since
[$\mathfrak b\le\mathfrak c$](../../theorems/bounding-number-bounds.md),
the cube [fails both transversal dichotomies](../../theorems/transversal-grid-product.md).
So does the product, since
[either dichotomy would pass to the cube](../../theorems/product-transversal-dichotomies-reflect.md)
by fixing a point of the circle.
