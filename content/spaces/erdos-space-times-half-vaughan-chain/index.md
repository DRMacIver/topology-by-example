---
name: "Erdős space times the upper half of the Jones chain of Vaughan's space"
construction:
  operator: product
  args: [erdos-space, half-vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ErdosSpace × TopologyByExample.HalfVaughanChain"
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: "the product of Erdős space and the upper half of the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be [Erdős space](../erdos-space/index.md), and let $Y$ be the [upper half of the Jones chain of Vaughan's space](../half-vaughan-chain/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $Y$ is [regular](../half-vaughan-chain/regular.md) but [not completely regular](../half-vaughan-chain/completely-regular.md): no continuous real function separates the end $+\infty$ from the copy of $H$ in level $0$ of the chain, where $H$ is one of the two closed sets used for the gluing. Erdős space is [metrizable](../erdos-space/metrizable.md), hence regular. So the product is [regular](../../theorems/product-regular.md) but [not completely regular](../../theorems/product-completely-regular.md). Nevertheless, any two of its points are separated by a set that is both open and closed. Indeed, [$X$ is totally separated](../erdos-space/totally-separated.md), [so is $Y$](../half-vaughan-chain/totally-separated.md), and hence [so is the product](../../theorems/product-totally-separated.md).

Both factors are first countable: $X$ has [a countable base](../erdos-space/second-countable.md), and $Y$ is [first countable](../half-vaughan-chain/first-countable.md). So the product is [first countable](../../theorems/product-first-countable.md). It [does not satisfy the countable chain condition](../../theorems/product-countable-chain-condition-second-factor.md), because $Y$ [does not](../half-vaughan-chain/countable-chain-condition.md).

The metrizable space $X$ is sequential, [perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md) and [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md). The space $Y$ is [sequentially compact](../half-vaughan-chain/sequentially-compact.md), hence [countably compact](../../theorems/sequentially-compact-implies-countably-compact.md). So the product is [countably paracompact](../../theorems/product-sequential-countably-compact-factor.md). It is also [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), because [$X$ is](../erdos-space/second-category.md).
