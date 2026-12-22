---
name: No two-pole extension is ultraconnected
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.ultraconnected]
status: lean
lean: TopologyByExample.TwoPoleExtension.not_ultraconnectedSpace
---
## Statement

No [two-pole extension](../operators/two-pole-extension.md) is
[ultraconnected](../properties/ultraconnected.md).

## Proof

For each pole, its complement is open in $S(X)$, so the two pole singletons $\{p\}$ and
$\{q\}$ are disjoint nonempty closed sets of $S(X)$. $\blacksquare$
