---
name: Unit interval wedged with Sierpiński space
construction:
  operator: wedge
  args: [unit-interval, sierpinski-space]
lean:
  type: TopologyByExample.ClosedPointWedge unitInterval Prop
  module: TopologyByExample.Operators.Wedge
forms:
  subject: the unit interval wedged with Sierpiński space
---
## Definition

Take the [closed-point wedge](../../operators/wedge.md) of the
[unit interval](../unit-interval/index.md) with
[Sierpiński space](../sierpinski-space/index.md). This adds an isolated
point to the interval. Every neighbourhood of the point of attachment
contains the added point.
