---
name: Intersections within a spoke
status: lean
lean: TopologyByExample.FoldedFan.unicoherent_spoke
---
## Statement

On any one spoke two compact connected subsets have connected or
empty intersection.

## Proof

On a folded spoke take the images of $[0,a-r]$, $[a-r,a]$ and
$[a+r,4]$. Each is an embedded interval, and all pairwise intersections
consist of the single point where the ends of the folded segment
coincide. On an interval the assertion follows by convexity. Apply
[the union theorem](../../../theorems/unicoherent-point-union.md)
twice. An unfolded spoke is itself an interval. $\blacksquare$
