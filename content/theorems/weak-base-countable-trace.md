---
name: 'Countable traces of a closed set with countably many nonisolated points'
kind: general
concerns:
  properties: [weakly-first-countable, t1, countable]
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_trace
---
## Statement

Let $S$ be closed and $U$ open in a
[weakly first countable](../properties/weakly-first-countable.md)
[$T_1$](../properties/t1.md) space. Suppose $V\subseteq U$ and every
open cover of $U$ has a finite subfamily covering $V$. If the
nonisolated points of $S$ in $U$ form a
[countable](../properties/countable.md) set, then $S\cap V$ is countable.

## Proof

Write $D$ for those nonisolated points and $Z$ for the points of
$U$ isolated in $S$. Take
[weak base indices](weak-base-isolated-bounds.md) $f_z\in\mathbb N^D$
for $z\in Z$. For every $g\in\mathbb N^D$ the set
$A=\{z\in Z:f_z\le g\}$ is closed and discrete in $U$. Cover $U$
by $U\setminus A$ and one open set isolating each point of $A$.
Finitely many members cover $V$, so $A\cap V$ is finite.

Consequently, on $Z\cap V$ the map $z\mapsto f_z$ has finite fibres
and discrete range. Indeed, a nonisolated point in its range would be
the limit of a sequence of distinct vectors there, since
$\mathbb N^D$ is first countable. Each coordinate of this sequence
is eventually constant, so all its vectors lie below a single
pointwise bound, which we have ruled out. The range is countable
by second countability of $\mathbb N^D$. This counts $Z\cap V$,
and the remaining points of $S\cap V$ lie in $D$. $\blacksquare$
