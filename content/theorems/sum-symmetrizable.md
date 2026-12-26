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

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [symmetrizable](../properties/symmetrizable.md)
if and only if both $X$ and $Y$ are symmetrizable.

## Proof

Say that a symmetric distance on a space *tests openness* if a set $U$ is
open exactly when it contains a ball of positive radius about each of its points.

*If $X$ and $Y$ are symmetrizable.* Take symmetric distances on $X$ and
$Y$ that test openness. Retain each on its summand and put the distance
between points of different summands equal to $1$. The result is symmetric
and vanishes only on the diagonal. Its balls of radius at most $1$ are
balls of the summand containing their centre. Radii can always be
decreased, so a set contains a ball about each of its points exactly when
its traces on $X$ and $Y$ do so in the summands. This holds exactly when both
traces are open, that is, when the set is open in $X \sqcup Y$.

*If $X \sqcup Y$ is symmetrizable.* We show that a symmetric distance
testing openness on a space restricts to one on any open subspace $A$.
Every relatively open set $U$ in $A$ is open in the ambient space, so it
contains a ball about each of its points. Conversely, suppose that
$U \subseteq A$ contains a relative ball about each of its points. Since
$A$ is open, the radius at each point can be decreased until the ambient
ball lies in $A$. That ball then lies in $U$, so $U$ is open. Apply this
to each summand. $\blacksquare$
