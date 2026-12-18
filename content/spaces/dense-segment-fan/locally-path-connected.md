---
value: false
status: lean
lean: TopologyByExample.DenseSegmentFan.not_locallyPathConnectedSpace
---
Two distinct branches meet only at the origin. Indeed, write their indices
as $j=(n,k)$ and $i=(m,l)$, ordered so that $n\leq m$. All points of
$B_j$ have value zero in coordinate $i$. On $B_i$ this coordinate is
positive except at the origin.

For a path in $X\setminus\{0\}$ the inverse images of the
[compact branches](sigma-compact.md) form a countable pairwise disjoint
closed cover of $[0,1]$. By [Sierpiński's theorem on countable partitions
of continua](../../theorems/sierpinski-theorem.md), only one of the inverse
images is nonempty. Thus every path-connected subset away from the origin
lies in a single branch. Since each branch has
[empty interior](second-category.md), no point of $X\setminus\{0\}$ has
a path-connected neighbourhood contained in this open set.
$\blacksquare$
