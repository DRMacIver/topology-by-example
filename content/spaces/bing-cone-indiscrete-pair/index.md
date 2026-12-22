---
name: Product of the cone over Bing's Example H and the indiscrete pair
construction:
  operator: product
  args: [uniform-cone-bing-example-h, indiscrete-pair]
conditions:
- {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformCone TopologyByExample.BingExampleH.Space × WithTopology Bool ⊤
  module: TopologyByExample.Theorems.DiagonalRoots
forms:
  subject: the product of the cone over Bing's Example H and the indiscrete pair
---
## Definition

Take the [product](../../operators/product.md) of the
[uniform-height cone over Bing's Example H](../uniform-cone-bing-example-h/index.md)
with the [indiscrete pair](../indiscrete-pair/index.md). Each point of
the cone is replaced by two points with the same neighbourhoods.

## Description

The product is [normal](../../theorems/product-indiscrete-normal.md).
No singleton is closed, so it has
[countable extent](../../theorems/no-closed-point-countable-extent.md).
If the product were collectionwise normal, the property would pass
[first to the cone](../../theorems/product-collectionwise-normal-reflection.md)
and then to [its base](../../theorems/uniform-cone-collectionwise-normal-reflection.md).
This contradicts the [failure of collectionwise normality in Example H](../bing-example-h/collectionwise-normal.md).
