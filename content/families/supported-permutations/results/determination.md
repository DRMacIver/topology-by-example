---
name: 'Determination by subspaces with $G_\delta$ points'
order: 15
status: lean
lean: TopologyByExample.PointwisePerm.Data.determining_iff
---
## Statement

There is a [point-countable determining cover](../../../theorems/determining-covers-points.md) of $G$ by subspaces
in which every point is a $G_\delta$ if and only if $I$ is
countable.

## Proof

*Countability gives a cover.* Take the cover $\{G\}$. Fixing the
values at the countably many inputs expresses each singleton as
a countable intersection of open sets.

*A cover gives countability.* Since $G$ is regular Hausdorff,
the [$G_\delta$ point theorem for determining covers](../../../theorems/determining-covers-points.md)
applies. In particular the pseudocharacter at the identity
is countable. The [local cardinal functions](local-cardinals.md)
therefore force $I$ to be countable. $\blacksquare$
