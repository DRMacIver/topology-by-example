---
name: Product of the cone over Cohen's modified plank and the indiscrete pair
construction:
  operator: product
  args: [uniform-cone-cohen-modified-plank, indiscrete-pair]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformCone TopologyByExample.CohenModifiedPlank × WithTopology Bool ⊤
  module: TopologyByExample.Theorems.CohenConeNormal
forms:
  subject: the product of the cone over Cohen's modified plank and the indiscrete pair
---
## Definition

Take the [product](../../operators/product.md) of the
[uniform-height cone over Cohen's modified plank](../uniform-cone-cohen-modified-plank/index.md)
and the [indiscrete pair](../indiscrete-pair/index.md).

## Description

Each point of the cone has been replaced by two points with identical
neighbourhoods. There is no closed point, so the product has
[countable extent](../../theorems/no-closed-point-countable-extent.md).
It inherits [collectionwise normality](../../theorems/product-indiscrete-collectionwise-normal.md)
from the [cone](../uniform-cone-cohen-modified-plank/collectionwise-normal.md).
Strong collectionwise normality would
[pass to the cone](../../theorems/product-strongly-collectionwise-normal-reflection.md),
where [it fails](../uniform-cone-cohen-modified-plank/index.md).
