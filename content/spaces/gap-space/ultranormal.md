---
value: true
status: lean
lean: TopologyByExample.GapSpace.ultranormal
---
Let $H,K$ be disjoint closed sets. Their inverse images under the
[continuous map](results/ordinal-map.md) $\alpha\mapsto e_\alpha$
are disjoint closed subsets of $\omega_1$, so one is bounded.
Indeed, if both were unbounded, a strictly increasing sequence
chosen alternately from them would have a
[countable supremum](../omega-one/results/countable-sets-bounded.md)
belonging to both.

Suppose the first inverse image is bounded. It is a closed subset
of a compact ordinal interval, so its image $H\cap E$ is compact.
Each point of $H\cap E$ has a [clopen neighbourhood](zero-dimensional.md)
missing $K$. A finite union $V$ of these neighbourhoods covers
$H\cap E$. Now $H\setminus V$ is closed and consists of isolated
points, so is open too. Thus $V\cup(H\setminus V)$ is a clopen
set containing $H$ and missing $K$. If the second inverse image is
bounded, exchange the roles of $H$ and $K$ and take the complement
of the resulting separator. $\blacksquare$

In particular the space is [normal](../../theorems/ultranormal-implies-normal.md).
