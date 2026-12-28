---
name: 'A test for nowhere denseness'
order: 10
status: lean
lean: TopologyByExample.IdealPoint.nowhere_of_locally_finite
---
## Statement

Let $X$ be a crowded $T_1$ space. Suppose that each point of $A\subseteq X$
has a neighbourhood meeting $A$ in a finite set. Then $A$ is nowhere dense.

## Proof

Otherwise some nonempty open $V$ is contained in $\overline A$.
Choose $x\in V\cap A$ and an open neighbourhood $U$ of $x$ inside
$V$ meeting $A$ in a finite set. But $U\cap A$ is dense in $U$
and closed in $X$, so $U$ is finite. In a $T_1$ space each point
of a finite open set is isolated. $\blacksquare$
