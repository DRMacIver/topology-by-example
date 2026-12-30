---
name: Countable image on the moved points
status: lean
lean: TopologyByExample.ProjectiveParity.Family.moved
order: 70
---
## Statement

For every $S\subseteq X$ and every continuous $f:S\to X$,
the set $f[\{x\in S:f(x)\ne x\}]$ is countable.

## Proof

Partition $S$ into the nine sets of points in $X_i$ whose
images belong to $X_j$. On each piece with $i\ne j$ the
[whole image is countable](maps-between-parts.md).
On each piece with $i=j$ apply the
[moved image theorem](../../../theorems/souslin-marker-countable-moved-image.md)
for the $i$th tree. Take the union of the nine bounds. $\blacksquare$
