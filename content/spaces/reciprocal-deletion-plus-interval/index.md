---
name: "Unit-fraction complement with a closed interval"
aliases: []
construction:
  operator: sum
  args: [reciprocal-deletion, unit-interval]
lean:
  type: "TopologyByExample.PolishLineGap.Space ⊕ unitInterval"
  module: TopologyByExample.Spaces.PolishLineGapCompact
forms:
  subject: the unit-fraction complement with a closed interval
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of
[$X=\mathbb R\setminus\{1/n:n=1,2,\ldots\}$](../reciprocal-deletion/index.md)
and [the closed interval $[0,1]$](../unit-interval/index.md).

## Description

Both summands embed in the real line, so their
[sum does too](../../theorems/sum-embeddable-in-real-line.md).
Yet the compact summand prevents the sum from being
[linearly orderable](linearly-orderable.md).
