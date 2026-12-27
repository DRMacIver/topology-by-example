---
name: 'Countability of the underlying set and complete normality'
order: 25
status: lean
lean: TopologyByExample.PointwisePerm.Data.countability
---
## Statement

These conditions are equivalent.

1. $I$ is countable.
2. $G$ is second countable.
3. $G$ is metrizable.
4. $G$ is first countable.
5. All singletons in $G$ are $G_\delta$.
6. $G$ is completely normal.

## Proof

*Countability implies the topological conditions.* The countable
product of countable discrete spaces is second countable and
metrizable. The group inherits both properties, and metrizability
gives complete normality. First countability and the $G_\delta$
condition follow.

*The first four topological conditions force countability.*
Second countability or metrizability gives first countability,
which gives $G_\delta$ points in a Hausdorff space. Use the
[pseudocharacter](local-cardinals.md) to conclude.

*Complete normality forces countability.* Suppose $I$ is
uncountable. Choose disjoint pairs $P_n$ and write $S=\bigcup_n P_n$.
Let $A$ consist of the transpositions $a_n$ of $P_n$ and let $B$
consist of all transpositions of pairs outside $S$. The closure
of $A$ fixes $I\setminus S$ and the closure of $B$ fixes $S$, so
each set misses the closure of the other.

Suppose open $U,V$ contain $A,B$ respectively. Choose a cylinder
at each $a_n$ inside $U$. Choose $b\in B$ moving two points
outside the countable union of their finite input sets. A cylinder
at $b$ inside $V$ uses finitely many inputs, so some $P_n$ misses
them all. Then $a_n b=b a_n$ belongs to both $U$ and $V$. This
contradicts complete normality. $\blacksquare$
