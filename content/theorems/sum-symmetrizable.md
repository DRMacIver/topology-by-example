---
name: A disjoint sum is symmetrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: symmetrizable
status: lean
lean: TopologyByExample.Develop.symmetrizable_sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [symmetrizable](../properties/symmetrizable.md)
if and only if both $X$ and $Y$ are symmetrizable.

## Proof

Suppose $X$ and $Y$ have symmetric distances testing openness. Retain
each distance on its summand and put the distance between points of
different summands equal to $1$. Balls of radius less than $1$ stay
in one summand. They test openness in the sum since a set is open
exactly when its traces on the summands are open.

Conversely, a symmetric distance testing openness restricts to one
on any open subspace $A$. Every relatively open set $U$ in $A$ is
open in the ambient space, so it contains a ball about each of its
points. If $U\subseteq A$ contains a relative ball about each point,
shrink its radius at that point until the ambient ball lies in $A$.
This is possible since $A$ is open. The smaller ambient ball then
lies in $U$, proving openness. Apply this to each summand. $\blacksquare$
