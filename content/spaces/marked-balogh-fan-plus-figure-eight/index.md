---
name: Marked Balogh fan plus a figure-eight
construction:
  operator: sum
  args: [interval-fan-marked-balogh, figure-eight]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.IntervalFan (TopologyByExample.MarkedBalogh.Space) ⊕ TopologyByExample.FigureEight"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle14
forms:
  subject: the marked Balogh fan plus a figure-eight
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of the
[interval fan over the marked Balogh space](../interval-fan-marked-balogh/index.md)
and a [figure-eight](../figure-eight/index.md).

## Description

The sum is [normal](../../theorems/sum-normal.md) and
[$T_1$](../../theorems/sum-t1.md). It
[fails countable metacompactness](../../theorems/sum-countably-metacompact.md)
because the fan does. It is a [Dowker space](../../properties/dowker.md)
with [Euler characteristic zero](euler-characteristic-zero.md).
