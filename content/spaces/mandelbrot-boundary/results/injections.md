---
name: 'Singleton components of the mapping space'
status: lean
lean: TopologyByExample.MandelbrotBoundary.connectedComponent_eq_singleton
order: 28
---
## Statement

For any normal Hausdorff space $Y$ of dimension at most one, each
continuous injection $f:B\to Y$ forms a connected component of $C(B,Y)$
in the compact-open topology.

## Proof

Take any other map $g$ and a point where the two differ. There are
[arbitrarily small circles](small-circles.md) at this point.
A [clopen set](../../../theorems/small-circles-clopen-maps.md)
therefore contains $f$ and misses $g$. Since this holds for every other
$g$, the connected component of $f$ is the singleton $\{f\}$. $\blacksquare$
