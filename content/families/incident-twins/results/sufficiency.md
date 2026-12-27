---
name: 'Separators from cutoffs'
order: 7
status: lean
lean: TopologyByExample.IncidentTwins.Graph.strong_of_cutoffs
---
## Statement

If the graph [admits cutoffs](thinning.md), then $X$ is
[continuously Urysohn](../../../theorems/continuously-urysohn-weakly.md).

## Proof

Let $n(a)$ be cutoffs. The [clopen tails](tails.md)
$V(a,i,n(a))$ are pairwise disjoint for different $(a,i)$.
Indeed any overlap between tails for different codes would
require an edge reaching both thresholds.

For a pair in the [clopen union of rectangles](rectangles.md)
$R_n$, choose the tail of the first coordinate. This clopen set
contains the first point and misses the second. The choice is
constant throughout that rectangle.

Outside $R_n$, two distinct points have
[different keys](keys.md). Use the clopen set requiring agreement
with the first point's key at the
[first differing index](../../../theorems/discrete-sequence-continuously-urysohn.md).
The choice is locally constant there. The two rules combine into
a [locally constant choice](../../../theorems/clopen-choices-continuously-urysohn.md)
on the whole deleted square. $\blacksquare$
