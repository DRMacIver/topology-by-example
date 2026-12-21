---
name: Two-sided chain of aspherical Higman spaces plus a figure-eight
construction:
  operator: sum
  args: [aspherical-higman-chain, figure-eight]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BeadChain TopologyByExample.FinitePoset.HigmanAspherical.hopPoint ⊕ TopologyByExample.FigureEight"
  module: TopologyByExample.Spaces.BeadHigman
forms:
  subject: the two-sided chain of aspherical Higman spaces plus a figure-eight
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of the
[two-sided chain of aspherical Higman spaces](../aspherical-higman-chain/index.md)
and a [figure-eight](../figure-eight/index.md).

## Description

The two summands contribute $1$ and $-1$ respectively to the
[Euler characteristic](euler-characteristic-zero.md), so it vanishes.
