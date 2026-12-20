---
name: Wedge of the four-square complex with four suspended projective planes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWFrame.zero_nonempty}
lean:
  type: TopologyByExample.CWFrame.ZeroSpace
  module: TopologyByExample.Spaces.CWFrameZero
forms:
  subject: the wedge of the four-square complex with four suspended projective planes
---
## Definition

Let $X$ be the [four-square complex](../four-square-complex/index.md).
Choose a vertex $p$ in its order complex. Take four disjoint copies of
the [suspension of the complex projective plane](../suspended-complex-projective-plane/index.md).
In their disjoint union with $X$, identify the four lower poles with $p$
and leave all other points distinct. Give this wedge the quotient topology.

## Description

The wedge has [Euler characteristic zero](euler-characteristic-zero.md).
The Lefschetz number of its identity map therefore vanishes.
Nevertheless, [every continuous self-map has a fixed point](fixed-point-property.md).
The summands have nonzero Euler characteristics of opposite signs,
and a map moving the common point must have a fixed point elsewhere
in one of the summands.
