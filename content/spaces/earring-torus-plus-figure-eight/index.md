---
name: Pinched Hawaiian earring over the Higman complex plus a figure-eight
construction:
  operator: sum
  args: [earring-torus, figure-eight]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.EarringTorus.Example ⊕ TopologyByExample.FigureEight"
  module: TopologyByExample.Spaces.EarringTorus.Euler
forms:
  subject: the pinched Hawaiian earring over the Higman complex plus a figure-eight
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of the
[pinched Hawaiian earring over the Higman complex](../earring-torus/index.md)
and a [figure-eight](../figure-eight/index.md).

## Description

The two summands contribute $1$ and $-1$ respectively to the
[Euler characteristic](euler-characteristic-zero.md), so it vanishes.
