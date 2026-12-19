---
name: Product of the cone over the iterated Bing space and the indiscrete pair
construction:
  operator: product
  args: [uniform-cone-iterated-bing, indiscrete-pair]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformCone TopologyByExample.IteratedBing.Space × WithTopology Bool ⊤
  module: TopologyByExample.Spaces.IteratedBing
forms:
  subject: the product of the cone over the iterated Bing space and the indiscrete pair
---
## Definition

Take the [product](../../operators/product.md) of the
[uniform-height cone over the iterated Bing space](../uniform-cone-iterated-bing/index.md)
and the [two-point indiscrete space](../indiscrete-pair/index.md).

## Description

The cone is perfectly normal, hence
[countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md).
Since the indiscrete pair is compact, regular and second countable,
the product is [normal](../../theorems/product-normal-compact-regular-second-countable.md).
The pair is also separable, so the product retains the
[countable chain condition](../../theorems/product-countable-chain-condition-separable.md).

Each point has a second point with the same neighbourhoods.
Thus no point is closed, giving
[countable extent](../../theorems/no-closed-point-countable-extent.md).
Strong collectionwise normality would
[pass to the cone](../../theorems/product-strongly-collectionwise-normal-reflection.md),
where [it fails](../uniform-cone-iterated-bing/index.md).
