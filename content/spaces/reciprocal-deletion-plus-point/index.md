---
name: "Unit-fraction complement with an isolated point"
aliases: []
construction:
  operator: sum
  args: [reciprocal-deletion, one-point-space]
lean:
  type: "TopologyByExample.PolishLineGap.Space ⊕ Unit"
  module: TopologyByExample.Spaces.PolishLineGapCompact
forms:
  subject: the unit-fraction complement with an isolated point
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of
[$X=\mathbb R\setminus\{1/n:n=1,2,\ldots\}$](../reciprocal-deletion/index.md)
and [a singleton](../one-point-space/index.md).

## Description

Both summands embed in the real line, so their
[sum does too](../../theorems/sum-embeddable-in-real-line.md).
Yet the compact summand prevents the sum from being
[linearly orderable](linearly-orderable.md).
