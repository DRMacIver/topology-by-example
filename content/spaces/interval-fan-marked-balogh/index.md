---
name: Interval fan over the marked Balogh space
construction:
  operator: interval-fan
  args: [marked-balogh]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IntervalFan (TopologyByExample.MarkedBalogh.Space)
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle14
forms:
  subject: the interval fan over the marked Balogh space
---
## Definition

Form the [interval fan](../../operators/interval-fan.md) over the
[marked Balogh space](../marked-balogh/index.md).

## Description

The fan is [normal](../../theorems/interval-fan-normal.md) and
[$T_1$](../../theorems/interval-fan-t1.md). Its
[closed base](../../theorems/interval-fan-base.md)
[fails countable metacompactness](../marked-balogh/countably-metacompact.md),
so [the fan does too](../../theorems/interval-fan-countably-metacompact-reflection.md).
It is therefore a [Dowker space](../../properties/dowker.md).

The base is [zero-dimensional](../marked-balogh/zero-dimensional.md)
and [$T_1$](../marked-balogh/t1.md), hence totally path disconnected.
Thus the fan is [weakly contractible](../../theorems/interval-fan-weakly-contractible.md)
and has the [fixed-point property](../../theorems/interval-fan-fixed-point-property.md).
