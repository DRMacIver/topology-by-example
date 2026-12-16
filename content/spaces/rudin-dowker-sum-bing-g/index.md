---
name: Sum of Rudin’s Dowker space and Bing’s Example G
aliases: []
construction:
  operator: sum
  args: [rudin-dowker-space, bing-example-g]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RudinDowker.Space ⊕ TopologyByExample.BingExampleG.Space
  module: TopologyByExample.Theorems.Separation.Bundle04
forms:
  subject: the sum of Rudin’s Dowker space and Bing’s Example G
---
## Definition

Let $R$ be [Rudin’s Dowker space](../rudin-dowker-space/index.md)
and $G$ be [Bing’s Example G](../bing-example-g/index.md). Take the
[disjoint sum](../../operators/sum.md) $R\sqcup G$. A subset is open
if its traces on the two summands are open in their respective spaces.

## Description

Both summands are normal Hausdorff, so their sum is
[normal](../../theorems/sum-normal.md) and
[Hausdorff](../../theorems/sum-t2.md). Since $R$ is
[not countably paracompact](../rudin-dowker-space/countably-paracompact.md),
[neither is the sum](../../theorems/sum-countably-paracompact.md).
Thus the sum is a [Dowker space](../../properties/dowker.md).
The [failure of collectionwise Hausdorffness in $G$](../bing-example-g/collectionwise-hausdorff.md)
also [passes to the sum](../../theorems/sum-collectionwise-hausdorff.md).
