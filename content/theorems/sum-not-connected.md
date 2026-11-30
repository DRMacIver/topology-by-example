---
name: A disjoint sum of two nonempty spaces is not connected
kind: transfer
operator: sum
clauses:
  - [~result.connected]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.not_preconnectedSpace_sum
---
## Statement

If $X$ and $Y$ are nonempty, then $X \sqcup Y$ is not
[connected](../properties/connected.md).

## Proof

The summands $X$ and $Y$ are disjoint open subsets of $X \sqcup Y$ with union
$X \sqcup Y$, and both are nonempty. $\blacksquare$

The condition is needed: $X \sqcup \emptyset$ is homeomorphic to $X$, which may be
connected.
