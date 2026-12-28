---
name: 'Countable determining covers with few nonisolated points'
kind: general
concerns: {properties: [regular, t1, first-countable, metrizable]}
status: lean
lean: TopologyByExample.DeterminingCover.countable_cover
---
## Statement

Let $X$ be a [regular](../properties/regular.md),
[$T_1$](../properties/t1.md), [first countable](../properties/first-countable.md)
space and $S\subseteq X$ a countable set containing all nonisolated
points. Then $X$ has a countable
[determining cover](determining-covers-points.md) by
[metrizable](../properties/metrizable.md) subspaces.

## Proof

Put $D=X\setminus S$. Use $S$, $D$ and each $D\cup\{x\}$
for $x\in S$. This is a countable cover. The local bases at the
points of $S$ give a countable base for $S$, so
[Urysohn’s theorem](regular-t2-second-countable-implies-metrizable.md)
metrizes $S$. The subspace $D$ is discrete. Each $D\cup\{x\}$
is discrete or [almost discrete](../properties/almost-discrete.md),
and in the latter case it is even
[completely metrizable](t1-first-countable-almost-discrete-implies-completely-metrizable.md).

Suppose $U$ has open traces on these subspaces. At $x\in U\cap S$
choose open neighbourhoods $V$ and $W$ of $x$ in $X$ with
$V\cap S\subseteq U$ and $W\cap(D\cup\{x\})\subseteq U$.
Then $V\cap W\subseteq U$. All remaining points of $U$ are isolated.
Thus $U$ is open. $\blacksquare$
