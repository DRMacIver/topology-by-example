---
name: Rationals wedged with Sierpiński space
aliases: []
construction:
  operator: wedge
  args: [rationals, sierpinski-space]
lean:
  type: TopologyByExample.ClosedPointWedge ℚ Prop
  module: TopologyByExample.Operators.ConsolidatedPart03
---
## Definition

Take the [closed-point wedge](../../operators/wedge.md) of
[the rationals](../rationals/index.md) with [Sierpiński space](../sierpinski-space/index.md).
This adds one isolated point to the rationals. An open set containing the point
of attachment must also contain the new point.

## Description

The wedge [fails to be cozero complemented](../../theorems/wedge-cozero-isolated.md).
The first summand is perfectly normal and has no isolated points, while
Sierpiński space is hyperconnected and has two points.
