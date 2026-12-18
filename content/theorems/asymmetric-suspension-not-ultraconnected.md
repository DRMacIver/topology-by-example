---
name: "No asymmetric suspension is ultraconnected"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [~result.ultraconnected]
status: lean
lean: TopologyByExample.DecoratedSuspension.not_ultraconnectedSpace
---
## Statement

No asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) is [ultraconnected](../properties/ultraconnected.md).

## Proof

The singletons $\{p\}$ and $\{q_0\}$ are disjoint nonempty closed sets of $S_{\mathrm{asym}}(X)$,
since each is the complement of an open set. $\blacksquare$
