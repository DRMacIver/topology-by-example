---
name: The Smyth powerdomain is ultraconnected
kind: transfer
operator: smyth-powerdomain
clauses:
  - [result.ultraconnected]
status: lean
lean: TopologyByExample.SmythPowerdomain.ultraconnectedSpace
---
## Statement

The [Smyth powerdomain](../operators/smyth-powerdomain.md) of every space
is [ultraconnected](../properties/ultraconnected.md).

## Proof

For any two nonempty compact saturated sets $K,L$, their union is again
nonempty, compact and saturated. Any basic open box containing the union
contains both $K$ and $L$. Thus $K\cup L$ belongs to the closures of
both singletons. $\blacksquare$
