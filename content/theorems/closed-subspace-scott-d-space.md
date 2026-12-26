---
name: Closed subspaces of Scott dcpos
kind: general
concerns:
  properties: [scott, d-space]
status: lean
lean: TopologyByExample.ScottClosed.scottTopologySpace
---
## Statement

Every closed subspace of a [$d$-space](../properties/d-space.md) with
the [Scott topology](../properties/scott.md) has the Scott topology
of its own [specialisation order](../glossary/specialisation-preorder.md).

## Proof

Let $A$ be a closed subset of $X$. Its specialisation order is the
restriction of the order on $X$. A nonempty directed subset $D$ of
$A$ has a supremum in $X$ belonging to $\overline D\subseteq A$.
It is also the supremum in $A$. Thus $A$ is a $d$-space, and every
relatively open subset of $A$ is Scott open.

Conversely, if $U$ is Scott open in $A$, then $V=U\cup(X\setminus A)$
is upper since $A$ is lower. Let a directed set have supremum in $V$.
If it has a member outside $A$, that member belongs to $V$. Otherwise
its supremum lies in $A$ and hence in $U$, so the directed set meets
$U$. Thus $V$ is Scott open in $X$, and $U=A\cap V$ is relatively
open. $\blacksquare$
