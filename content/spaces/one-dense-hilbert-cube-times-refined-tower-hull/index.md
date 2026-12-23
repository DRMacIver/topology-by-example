---
name: "Hilbert cube with one dense set declared open times the refined convex hull of the Franklin–Rajagopalan space"
construction:
  operator: product
  args: [one-dense-hilbert-cube, refined-tower-hull]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OneDenseCube.Space × TopologyByExample.RefinedTowerHull"
  module: TopologyByExample.Spaces.TowerHull
forms:
  subject: "the product of the Hilbert cube with one dense set declared open and the refined convex hull of the Franklin–Rajagopalan space"
---
## Definition

Let $Q$ be the [Hilbert cube with one dense set declared open](../one-dense-hilbert-cube/index.md), and let $R$ be the [refined convex hull of the Franklin–Rajagopalan space](../refined-tower-hull/index.md). The space is the [product](../../operators/product.md) $Q\times R$.

## Description

The factor $Q$ is [pseudocompact](../one-dense-hilbert-cube/pseudocompact.md) and $R$ is [sequentially compact](../refined-tower-hull/sequentially-compact.md), so the product is [pseudocompact](../../theorems/product-pseudocompact-sequentially-compact-factor.md). It is [not countably compact](../../theorems/product-countably-compact-first-factor.md): the space $Q$ is [second countable](../one-dense-hilbert-cube/second-countable.md), hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md), and it is [not σ-compact](../one-dense-hilbert-cube/sigma-compact.md), and [Lindelöf countably compact spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).

The space $Q$ is [a countable union of nowhere dense sets](../one-dense-hilbert-cube/second-category.md), and hence [so is the product](../../theorems/product-second-category-factors.md), although $R$ is [of second category](../refined-tower-hull/second-category.md). The product is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md), as both factors are ([$Q$](../one-dense-hilbert-cube/functionally-hausdorff.md), [$R$](../refined-tower-hull/functionally-hausdorff.md)). It is [not semiregular](../../theorems/product-semiregular.md), because $Q$ is [not semiregular](../one-dense-hilbert-cube/semiregular.md). It [does not have countable tightness](../../theorems/product-countable-tightness-factors.md), because $R$ [does not](../refined-tower-hull/countable-tightness.md).

The space $Q$ is [metacompact](../one-dense-hilbert-cube/metacompact.md), hence [countably metacompact](../../theorems/metacompact-implies-countably-metacompact.md), and it is second countable, hence sequential. The space $R$ is sequentially compact, hence [countably compact](../../theorems/sequentially-compact-implies-countably-compact.md). So the product is [countably metacompact](../../theorems/product-sequential-countably-compact-factor.md).

The space $Q$ is [injectively path connected](../one-dense-hilbert-cube/injectively-path-connected.md) and [locally injectively path connected](../one-dense-hilbert-cube/locally-injectively-path-connected.md), and $R$ is [path connected](../refined-tower-hull/path-connected.md) and [locally path connected](../refined-tower-hull/locally-path-connected.md). So the product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md).
