---
value: true
status: lean
lean: instance
---
Each basic open set is upper. If $(t,A)\not\le(u,B)$, a strict height
bound or a condition on a single coordinate separates the first point
from the second. Thus the order is exactly the specialisation order
and the space is $T_0$.

Let $D$ be nonempty and directed. If its points all have height zero,
intersect their omission sets at each coordinate. This gives the mask
of the supremum, also at height zero. At each coordinate a member of
$D$ with the fewest omissions realizes that intersection by directedness.
Consequently a single member realizes the intersections on any prescribed
finite prefix, so the supremum lies in the closure of $D$.

Otherwise take a positive point $p$ of $D$ from the earliest stage
represented among its positive points. By the first
[selection condition](index.md), no later point can lie above $p$.
Thus the cofinal part of $D$ above $p$ lies in that one stage.
It has a greatest element or is cofinal in the chain listed at that
stage. In the latter case the chain approaches its target from below
in height and eventually agrees with the target at every coordinate.
Hence the target is the supremum and belongs to the closure of $D$.
$\blacksquare$
