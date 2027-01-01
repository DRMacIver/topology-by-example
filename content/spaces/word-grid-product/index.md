---
name: 'Product of the two word grids'
construction:
  operator: product
  args: [finite-support-grid, height-bound-grid]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: 'TopologyByExample.Alpha.Transversal.Paths.First × TopologyByExample.Alpha.Transversal.Paths.Heights'
  module: TopologyByExample.Spaces.TransversalPaths
forms:
  subject: 'the product of the two word grids'
---
## Definition

Take the [product](../../operators/product.md) of the
[grid tested at finite-support paths](../finite-support-grid/index.md)
and the [grid with height bounds](../height-bound-grid/index.md).
Denote the grids by $X$ and $Y$, respectively.

## Description

Both factors have the partial transversal dichotomy even in
[every finite power](../../theorems/transversal-path-pair.md). On $X\times Y$ the
[full dichotomy holds](full-transversal-dichotomy.md) and the
[partial dichotomy fails](partial-transversal-dichotomy.md).
The failure occurs at the pair of origins and is witnessed by
rows in the diagonal copy of the common underlying set.
