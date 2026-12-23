---
name: 'Jones chain of the convex extension of Vaughan''s space times $C_p(\mathbb Q)$'
construction:
  operator: product
  args: [convex-vaughan-chain, cp-rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨Classical.arbitrary _, ⟨ContinuousMap.const ℚ 0⟩⟩"}
lean:
  type: "TopologyByExample.ConvexVaughanChain × TopologyByExample.PointwiseFunctionSpace ℚ ℝ"
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: 'the product of the Jones chain of the convex extension of Vaughan''s space and $C_p(\mathbb Q)$'
---
## Definition

Let $J$ be the [Jones chain of the convex extension of Vaughan's space](../convex-vaughan-chain/index.md), and let $C_p(\mathbb Q)$ be the [pointwise function space on the rationals](../cp-rationals/index.md). The space is the [product](../../operators/product.md) $J\times C_p(\mathbb Q)$.

## Description

The factor $J$ is [regular](../convex-vaughan-chain/regular.md) and [first countable](../convex-vaughan-chain/first-countable.md), and $C_p(\mathbb Q)$ is [metrizable](../../theorems/pointwise-function-space-metrizable.md). So the product is [regular](../../theorems/product-regular.md) and [first countable](../../theorems/product-first-countable.md). It is [not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md) and [not completely regular](../../theorems/product-completely-regular.md), because $J$ is [not functionally Hausdorff](../convex-vaughan-chain/functionally-hausdorff.md) and [not completely regular](../convex-vaughan-chain/completely-regular.md).

The space $J$ is [sequentially compact](../convex-vaughan-chain/sequentially-compact.md) and hence [countably compact](../../theorems/sequentially-compact-implies-countably-compact.md), and $C_p(\mathbb Q)$ is metrizable. So the product is [countably paracompact](../../theorems/product-sequential-countably-compact-factor.md).

The space $C_p(\mathbb Q)$ is [a countable union of nowhere dense sets](../../theorems/pointwise-function-space-meagre.md), and hence [so is the product](../../theorems/product-second-category-factors.md). The space $J$ is [path connected](../convex-vaughan-chain/path-connected.md) and [locally path connected](../convex-vaughan-chain/locally-path-connected.md). The space $C_p(\mathbb Q)$ is [contractible](../../theorems/pointwise-function-space-contractible.md), hence [path connected](../../theorems/contractible-implies-path-connected.md), and it is [locally path connected](../../theorems/pointwise-function-space-locally-path-connected.md). So the product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md).
