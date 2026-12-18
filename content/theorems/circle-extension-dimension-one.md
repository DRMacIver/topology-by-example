---
name: Extending maps to the circle in dimension at most one
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.circle_extension
---
## Statement

Let $X$ be [normal](../properties/normal.md) and of
[covering dimension at most one](../properties/dim-at-most-one.md).
Every continuous map from a closed subspace of $X$ to the
[circle](../spaces/circle/index.md) extends continuously over $X$.

## Proof

Write $A$ for the closed subspace. Extend the two real coordinates of the map
separately by Tietze's theorem, obtaining $F=(a,b)$. The closed set
$K=F^{-1}([-1/2,1/2]^2)$ misses $A$.

First construct a continuous $G:X\to\mathbb R^2$ missing the origin.
Require its first coordinate to be negative where $a\le -1/2$ and positive
where $a\ge 1/2$, and likewise for its second coordinate and $b$.
For each of the four possible pairs of signs, take the open set where neither
sign is forbidden. These four sets cover $X$. Refine them by a finite open
cover of multiplicity at most two and choose a subordinate partition of unity.
To each member of the refinement assign a vector in its prescribed open
quadrant, choosing successively to avoid the lines through the origin and
any earlier vector. The weighted sum of these vectors has the required signs
and never vanishes, since at most two weights are nonzero at a point.

Choose a continuous $w:X\to[0,1]$ equal to zero on $K$ and one on $A$.
The map $wF+(1-w)G$ misses the origin. On $K$ it equals $G$, and elsewhere
at least one coordinate has the same strict sign in $F$ and $G$.
Radial projection onto the circle now gives the extension. $\blacksquare$
