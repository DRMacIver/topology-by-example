---
name: 'Convex extension of Vaughan''s space times the pointwise function space $C_p(\mathbb Q)$'
construction:
  operator: product
  args: [convex-vaughan-extension, cp-rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨Classical.arbitrary _, ⟨ContinuousMap.const ℚ 0⟩⟩"}
lean:
  type: "TopologyByExample.ConvexVaughanExtension × TopologyByExample.PointwiseFunctionSpace ℚ ℝ"
  module: TopologyByExample.Theorems.CpSeparable
forms:
  subject: 'the product of the convex extension of Vaughan''s space and the pointwise function space $C_p(\mathbb Q)$'
---
## Definition

Let $X$ be the [convex extension of Vaughan's space](../convex-vaughan-extension/index.md), and let $Y$ be the [pointwise function space $C_p(\mathbb Q)$](../cp-rationals/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [ω-bounded](../convex-vaughan-extension/omega-bounded.md), hence [countably compact](../../theorems/omega-bounded-implies-countably-compact.md). It is also [first countable](../convex-vaughan-extension/first-countable.md) and [completely regular](../convex-vaughan-extension/completely-regular.md), but [not normal](../convex-vaughan-extension/normal.md). The space $Y$ is [metrizable](../../theorems/pointwise-function-space-metrizable.md), because $\mathbb Q$ is [countable](../rationals/countable.md). So the product is [first countable](../../theorems/product-first-countable.md) and [completely regular](../../theorems/product-completely-regular.md), but [not normal](../../theorems/product-normal-first-factor.md).

The product is nevertheless [countably paracompact](../../theorems/product-sequential-countably-compact-factor.md), because $X$ is countably compact and the metrizable space $Y$ is sequential, [perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md) and hence [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md). However, it is not metacompact. The space $X$ is [not weakly locally compact](../convex-vaughan-extension/weakly-locally-compact.md), so it is not compact. Since [metacompact countably compact spaces are compact](../../theorems/metacompact-countably-compact-implies-compact.md), $X$ is not metacompact, and [neither is the product](../../theorems/product-metacompact-first-factor.md). The product [does not satisfy the countable chain condition](../../theorems/product-countable-chain-condition-first-factor.md), as $X$ [does not](../convex-vaughan-extension/countable-chain-condition.md).

The points $0,1,\frac12,\frac13,\dots$ form an infinite compact subset of $\mathbb Q$. So $Y$ is [a countable union of nowhere dense sets](../../theorems/pointwise-function-space-meagre.md), and [so is the product](../../theorems/product-second-category-factors.md).

The space $X$ is [path connected](../convex-vaughan-extension/path-connected.md) and [locally path connected](../convex-vaughan-extension/locally-path-connected.md). The space $Y$ is [contractible](../../theorems/pointwise-function-space-contractible.md), hence [path connected](../../theorems/contractible-implies-path-connected.md), and it is [locally path connected](../../theorems/pointwise-function-space-locally-path-connected.md). So the product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md).
