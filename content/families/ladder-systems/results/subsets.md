---
name: 'All subsets of a graded space are $G_\delta$'
order: 9
status: lean
lean: TopologyByExample.LadderSystems.Data.Graded.all_gdelta
---
## Statement

In a ladder system space with a grading every subset is a $G_\delta$.

## Proof

Let $P$ be the set of tips. For any $Y\subseteq X$,
$$
Y=(X\setminus(P\setminus Y))\cap(P\cup(Y\setminus P)).
$$
The first factor is [open](closed-tips.md). In the second factor,
$Y\setminus P$ is open, and $P$ is a $G_\delta$ by taking, for
each $k$, all tips and all nodes of grade at least $k$.
These sets are open since the grade tends to infinity on each
ladder. A finite union of $G_\delta$ sets is a $G_\delta$. $\blacksquare$
