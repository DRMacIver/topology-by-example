---
name: Closed long ray with an interval at its tip
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IntervalTip.Space
  module: TopologyByExample.Spaces.IntervalTip.Base
forms:
  subject: the closed long ray with an interval at its tip
---
## Definition

Take disjoint copies of the [closed long ray](../closed-long-ray/index.md)
$L$ with last point $e$ and the unit interval $I$. A subset of their
union is open if its traces on $L$ and $I$ are open and it contains all of
$I$ whenever it contains $e$.

## Description

The interval is open and the original ray is closed. Every neighbourhood
of $e$ contains the interval, giving even a one-element
[local $\pi$-base](countable-pi-character.md) there. Yet the retraction
$r$ collapsing $I$ to $e$ prevents [paths](path-connected.md) from joining
$e$ to lower points of the ray. The whole space is
[locally connected](locally-connected.md).
