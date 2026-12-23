---
name: "Layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound times the rigid tree layer"
construction:
  operator: product
  args: [layered-separated-separable-canopy, rigid-tree-layer]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Canopy Unit)) × TopologyByExample.RigidTreeLayer.X"
  module: TopologyByExample.Spaces.RigidTreeLayer
forms:
  subject: "the product of the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound and the rigid tree layer"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound](../layered-separated-separable-canopy/index.md), and let $Y$ be the [rigid tree layer](../rigid-tree-layer/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The factor $Y$ is [countable](../rigid-tree-layer/countable.md), and $X$ has [cardinality $\mathfrak c$](../../families/layered-topologies/values/cardinality-c.md), so the product has [cardinality $\mathfrak c$](../../theorems/product-cardinality-c-left-smaller-other.md). It is [separable](../../theorems/product-separable.md), as [$X$](../../families/layered-topologies/values/separable.md) and [$Y$](../../theorems/countable-implies-separable.md) are. It is [totally separated](../../theorems/product-totally-separated.md), because both [$X$](../../families/layered-topologies/values/totally-separated.md) and [$Y$](../rigid-tree-layer/totally-separated.md) are.

The space $X$ is [not regular](../../families/layered-topologies/values/regular.md), [not countably metacompact](../../families/layered-topologies/values/countably-metacompact.md) and [not countably tight](../../families/layered-topologies/values/countable-tightness.md). Each of these defects passes to the product, which is [not regular](../../theorems/product-regular.md), [not countably metacompact](../../theorems/product-countably-metacompact-first-factor.md) and [not countably tight](../../theorems/product-countable-tightness-factors.md). From $Y$ it inherits that it is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since [$Y$ is one](../rigid-tree-layer/second-category.md), and that it is [not pseudocompact](../../theorems/product-pseudocompact-second-factor.md), since [$Y$ is not](../../theorems/functionally-hausdorff-pseudocompact-sigma-compact-implies-second-category.md).
