---
name: "Erdős space times the Jones chain of Vaughan's space"
construction:
  operator: product
  args: [erdos-space, vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ErdosSpace × TopologyByExample.VaughanChain"
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: "the product of Erdős space and the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be [Erdős space](../erdos-space/index.md), and let $Y$ be the [Jones chain of Vaughan's space](../vaughan-chain/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $Y$ is [regular](../vaughan-chain/regular.md) but [not functionally Hausdorff](../vaughan-chain/functionally-hausdorff.md): every continuous real function on it takes the same value at the two ends of the chain. Erdős space is [metrizable](../erdos-space/metrizable.md), hence regular. So the product is [regular](../../theorems/product-regular.md) but [not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md).

The space $X$ is [totally separated](../erdos-space/totally-separated.md), hence [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), and $Y$ is [totally disconnected](../vaughan-chain/totally-disconnected.md) but [not totally separated](../vaughan-chain/totally-separated.md). So the product is [totally disconnected](../../theorems/product-totally-disconnected.md) but [not totally separated](../../theorems/product-totally-separated.md). It is [not locally connected](../../theorems/product-locally-connected.md). Indeed, [locally connected, totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md), whereas $X$ has [no isolated point](../erdos-space/has-isolated-point.md).

Both factors are first countable: $X$ has [a countable base](../erdos-space/second-countable.md), and $Y$ is [first countable](../vaughan-chain/first-countable.md). So the product is [first countable](../../theorems/product-first-countable.md). It [does not satisfy the countable chain condition](../../theorems/product-countable-chain-condition-second-factor.md), because $Y$ [does not](../vaughan-chain/countable-chain-condition.md).

The metrizable space $X$ is sequential, [perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md) and [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md). The space $Y$ is [sequentially compact](../vaughan-chain/sequentially-compact.md), hence [countably compact](../../theorems/sequentially-compact-implies-countably-compact.md). So the product is [countably paracompact](../../theorems/product-sequential-countably-compact-factor.md). It is also [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), because [$X$ is](../erdos-space/second-category.md).
