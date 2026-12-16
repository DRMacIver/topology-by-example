---
name: Product of the pseudocircle with a two-point extension of the cofinite naturals
construction:
  operator: product
  args: [pseudocircle, cofinite-point-open-extension-cofinite-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Pseudocircle × TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
  module: TopologyByExample.Spaces.General.Bundle32
forms:
  subject: the product of the pseudocircle with the extension of the cofinite naturals
---
## Definition

Take the [product](../../operators/product.md) of the
[pseudocircle](../pseudocircle/index.md) with the
[cofinite-point extension of the open extension of the cofinite naturals](../cofinite-point-open-extension-cofinite-naturals/index.md).

## Description

This [countably infinite](countably-infinite.md) space has
[Euler characteristic zero](euler-characteristic-zero.md).
Its second factor has a
[nonopen path component](../cofinite-point-open-extension-cofinite-naturals/open-path-components.md),
so [the product does too](../../theorems/product-open-path-components.md).
