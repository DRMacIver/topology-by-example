---
name: A disjoint sum of two nonempty spaces is not strongly connected
kind: transfer
operator: sum
clauses:
  - [~result.strongly-connected]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.not_stronglyConnectedSpace_sum
---
## Statement

If $X$ and $Y$ are nonempty, then $X \sqcup Y$ is not [strongly connected](../properties/strongly-connected.md).

## Proof

The function that is $0$ on $X$ and $1$ on $Y$ is continuous, since $X$ and $Y$ are open in $X \sqcup Y$. Since $X$ and $Y$ are nonempty, it takes both values, so it is a nonconstant continuous real function. $\blacksquare$

The condition is needed: $X \sqcup \emptyset$ is homeomorphic to $X$, which may be strongly connected, for instance a one-point space.
