---
name: A disjoint sum of two nonempty spaces is not ultraconnected
kind: transfer
operator: sum
clauses:
  - [~result.ultraconnected]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.not_ultraconnectedSpace_sum
---
## Statement

If $X$ and $Y$ are nonempty, then $X \sqcup Y$ is not [ultraconnected](../properties/ultraconnected.md).

## Proof

Choose $x \in X$ and $y \in Y$, which is possible since both are nonempty. Since $X$ and $Y$ are closed in $X \sqcup Y$, the closure of $\{x\}$ lies in $X$ and the closure of $\{y\}$ lies in $Y$. So the two closures are disjoint. $\blacksquare$

The condition is needed: $X \sqcup \emptyset$ is homeomorphic to $X$, which may be ultraconnected, for instance a one-point space.
