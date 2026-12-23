---
name: "Comb of rational grids times the refined convex hull of the Franklin–Rajagopalan space"
construction:
  operator: product
  args: [grid-comb, refined-tower-hull]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GridAttachment.Comb × TopologyByExample.RefinedTowerHull"
  module: TopologyByExample.Spaces.TowerHull
forms:
  subject: "the product of the comb of rational grids and the refined convex hull of the Franklin–Rajagopalan space"
---
## Definition

Let $X$ be the [comb of rational grids](../grid-comb/index.md), and let $Y$ be the [refined convex hull of the Franklin–Rajagopalan space](../refined-tower-hull/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The comb $X$ is [T₁](../grid-comb/t1.md), [regular](../grid-comb/regular.md) and [hereditarily Lindelöf](../grid-comb/hereditarily-lindelof.md), hence [perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md). In particular it is [completely regular](../../theorems/normal-r0-implies-completely-regular.md) and so [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md). The space $Y$ is [functionally Hausdorff](../refined-tower-hull/functionally-hausdorff.md), but [not semiregular](../refined-tower-hull/semiregular.md) and [not regular](../refined-tower-hull/regular.md). So the product is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md) but [not semiregular](../../theorems/product-semiregular.md).

The space $X$ is [sequential](../grid-comb/sequential.md) and, being perfectly normal, [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md). The space $Y$ is [sequentially compact](../refined-tower-hull/sequentially-compact.md), hence [countably compact](../../theorems/sequentially-compact-implies-countably-compact.md). So the product is [countably paracompact](../../theorems/product-sequential-countably-compact-factor.md). It is [not metacompact](../../theorems/product-metacompact-second-factor.md). Indeed, $Y$ is Hausdorff and not regular, so it is not compact, whereas [metacompact countably compact spaces are compact](../../theorems/metacompact-countably-compact-implies-compact.md).

The product [does not have countable tightness](../../theorems/product-countable-tightness-factors.md), because $Y$ [does not](../refined-tower-hull/countable-tightness.md). It is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), because [$X$ is](../grid-comb/second-category.md).

The space $X$ is [connected](../grid-comb/connected.md) and [locally path connected](../grid-comb/locally-path-connected.md), hence [path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md). The space $Y$ is [path connected](../refined-tower-hull/path-connected.md) and [locally path connected](../refined-tower-hull/locally-path-connected.md). So the product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md).
