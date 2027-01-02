---
name: 'Square of the two word grid axes'
construction:
  operator: product
  args: [word-grid-axes, word-grid-axes]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: 'TopologyByExample.Alpha.Transversal.Paths.Axes × TopologyByExample.Alpha.Transversal.Paths.Axes'
  module: TopologyByExample.Spaces.TransversalPaths
forms:
  subject: 'the square of the two word grid axes'
---
## Definition

Take the [product](../../operators/product.md) of
[the union of the two axes](../word-grid-axes/index.md) with itself.

## Description

Each factor has both transversal dichotomies. The square
[has the full one](full-transversal-dichotomy.md) but
[fails the partial one](partial-transversal-dichotomy.md),
as it contains a copy of the
[product of the two grids](../word-grid-product/index.md).
