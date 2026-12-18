---
name: "No $S_3$-decorated suspension is ultraconnected"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [~result.ultraconnected]
status: lean
lean: TopologyByExample.DecoratedSuspension.not_ultraconnectedSpace
---
## Statement

No $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) is [ultraconnected](../properties/ultraconnected.md).

## Proof

The singletons $\{p\}$ and $\{q_0\}$ are disjoint nonempty closed sets of $S_{S_3}(X)$,
since each is the complement of an open set. $\blacksquare$
