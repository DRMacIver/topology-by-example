---
name: A nontrivial connected space has no clopen singleton
kind: general
concerns:
  properties: [connected, subsingleton, has-closed-point, has-isolated-point]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.no_clopen
---
## Statement

In a [connected](../properties/connected.md) space with at least two
points no point is both [isolated](../properties/has-isolated-point.md)
and [closed](../properties/has-closed-point.md).

## Proof

The singleton of such a point and its complement would be disjoint
nonempty open sets covering the space. $\blacksquare$
