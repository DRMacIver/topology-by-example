---
value: true
status: lean
lean: TopologyByExample.GenericIntervals.compactSetsCountable
---
Let $K$ be compact. By [first countability](first-countable.md)
and [σ-discreteness](sigma-discrete.md), there is a
[countable subset](../../theorems/compact-sets-in-first-countable-sigma-discrete-spaces.md)
$S\subseteq K$ such that every open set containing $S$ contains $K$.

For any real $x$, the set $F_x$ of all $(x,(a,b))$ is closed.
Its complement contains $*$ and admits
[basic neighbourhoods](index.md) with horizontal set
$\mathbb R\setminus\{x\}$ at each of its other points.
Thus every $F_x$ meeting $K$ meets $S$. There are only countably
many such sets, each countable, and they cover $K$ apart from a
possible $*$. $\blacksquare$
