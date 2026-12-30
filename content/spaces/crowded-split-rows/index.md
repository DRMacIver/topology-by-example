---
name: Crowded split rows
construction:
  operator: product
  args: [arens-fort-tagged-pairs, boolean-character-group]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SplitRows.crowded_nonempty}
lean:
  type: TopologyByExample.SplitRows.Crowded
  module: TopologyByExample.Spaces.CrowdedSplitRows
forms:
  subject: the space of crowded split rows
---
## Definition

Let $X$ be the [Arens–Fort extension of the tagged pairs](../arens-fort-tagged-pairs/index.md)
and let $G$ be the [Boolean group of coordinate characters](../boolean-character-group/index.md).
The space of **crowded split rows** is their [product](../../operators/product.md)
$X\times G$.

## Description

The group factor has [no isolated points](../boolean-character-group/has-isolated-point.md).
It is [countable](../boolean-character-group/countable.md), yet
[every convergent sequence is eventually constant](../boolean-character-group/sequentially-discrete.md).
The space $X$ is [anticompact](../arens-fort-tagged-pairs/anticompact.md) and Hausdorff,
so it is [sequentially discrete](../../theorems/anticompact-t1-implies-sequentially-discrete.md)
too, and [the product keeps this property](../../theorems/product-sequentially-discrete.md).

The product is [hereditarily Lindelöf](../../theorems/product-hereditarily-lindelof-countable-network.md).
Its square maps continuously onto the
[non-Lindelöf square of $X$](../arens-fort-tagged-pairs/lindelof-square.md),
so the product cannot be [ω-Lindelöf](../../theorems/omega-lindelof-implies-lindelof-square.md).

There is a [proper countable dense open set preserved by all homeomorphisms](results/invariant.md).
No orbit outside it is open.
