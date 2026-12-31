---
name: Square of the Noetherian space with paired labels
construction:
  operator: product
  args: [noetherian-paired-labels, noetherian-paired-labels]
lean:
  type: 'TopologyByExample.Alpha.NoethLabels.Point × TopologyByExample.Alpha.NoethLabels.Point'
  module: TopologyByExample.Spaces.AlphaProductsNoethSquare
forms:
  subject: the square of the Noetherian space with paired labels
---
## Definition

Let $X$ be the [Noetherian space with paired labels](../noetherian-paired-labels/index.md).
Take $X\times X$ with the [product topology](../../operators/product.md).

## Description

The space $X$ is [Fréchet–Urysohn](../noetherian-paired-labels/frechet-urysohn.md),
hence [sequential](../../theorems/frechet-urysohn-implies-sequential.md),
and [core-compact](../noetherian-paired-labels/alpha-4.md).
Its square is therefore
[sequential](../../theorems/product-sequential-core-compact.md)
and [core-compact](../../theorems/product-core-compact.md), yet
[fails $\alpha_4$](alpha-4.md). The square is
[countable](../../theorems/product-countable.md), hence countably
tight, so it
[has countable strong fan tightness](../../theorems/core-compact-countable-tightness-strong-fan.md).
Consequently it cannot be Fréchet–Urysohn, since that would
[make it strongly Fréchet–Urysohn](../../theorems/frechet-urysohn-strong-fan-implies-strongly-frechet-urysohn.md)
and [give $\alpha_4$](../../theorems/strongly-frechet-urysohn-implies-alpha-4.md).
