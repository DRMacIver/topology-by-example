---
name: 'Coordinates on a patch'
order: 1
status: lean
lean: TopologyByExample.TwinPatches.System.coordinates
---
## Statement

The cuts at each $x$ form a local base in $X$. The projection
$p$ is continuous, and on each patch it is an embedding with
compact image. All patches and cuts are clopen.

## Proof

If $y$ belongs to a cut at $x$, take a longer prefix at $p(y)$
witnessing agreement of $P_y$ and $P_x$. The corresponding cut at
$y$ lies inside the original one. At any point the cuts decrease
with the prefix length. This gives a topology with the stated open
local bases, in which cylinder preimages are open.

On $P_x$ the cuts about $y\in P_x$ agree, for all sufficiently long
prefixes, with the restrictions to $P_x$ of cylinder preimages about
$p(y)$. This proves continuity of the inverse onto $P_x$ and gives
compactness by the hypothesis on $p[P_x]$. Distinct codes can be
separated by disjoint cylinders, while twins have disjoint patches.
Thus the space is Hausdorff, so the compact open patches are closed.
Their intersections with clopen cylinder preimages are clopen too. $\blacksquare$
