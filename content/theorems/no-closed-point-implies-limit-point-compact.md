---
name: Spaces without closed points are limit point compact
kind: implication
hypotheses: [~has-closed-point]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.limitPointCompact_of_no_closedPoint
---
## Statement

Every space without a [closed point](../properties/has-closed-point.md)
is [limit point compact](../properties/limit-point-compact.md).

## Proof

Any set without an accumulation point is closed and discrete.
Every singleton in such a set would be closed in the whole space,
so the set is empty. $\blacksquare$
