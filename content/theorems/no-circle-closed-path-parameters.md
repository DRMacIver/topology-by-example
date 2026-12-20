---
name: Closedness of the parameters admitting a path in a closed set
kind: general
concerns: {properties: [t2, path-connected], spaces: [circle]}
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.isClosed_joinedIn_of_homotopic
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and contain no
[circle](../spaces/circle/index.md). Let $f,g:Y\to X$ be homotopic
continuous maps and $F$ a closed subset of $X$. The set of $y\in Y$
for which $f(y)$ and $g(y)$ can be joined by a path in $F$ is closed in $Y$.

## Proof

Choose a homotopy $H$ and put $K_y=H([0,1]\times\{y\})$.
For endpoints in $F$, a path between them in $F$ exists precisely when
they lie in the same component of $K_y\cap F$.

Indeed, for distinct endpoints a path in $F$ and the path in $K_y$
each [contain an arc](hausdorff-path-contains-arc.md) between the
endpoints, and [uniqueness](no-circle-unique-arcs.md) puts that arc
in $K_y\cap F$. Conversely $K_y$ is locally path connected. The map
from the interval onto $K_y$ is a quotient map by compactness. The
inverse image of a path component of an open subset is a union of
path components of an open subset of the interval and hence is open.
Thus in $K_y$ [connected sets contain the arcs between their points](no-circle-connected-sets-contain-arcs.md).
Equal endpoints are handled by a constant path.

Suppose $f(y),g(y)$ cannot be joined in $F$. If either endpoint
misses $F$, this remains true nearby. Otherwise the compact Hausdorff
space $K_y\cap F$ splits into disjoint compact parts containing the
respective endpoints, since distinct components of a compact Hausdorff
space are separated by a clopen set. Take disjoint open neighbourhoods
$U,V$ of these parts in $X$. For every $z$ sufficiently near $y$,
$$
 f(z)\in U,\qquad g(z)\in V,\qquad
 K_z\subseteq U\cup V\cup(X\setminus F).
$$
The last containment follows by compactness of the interval, since
the inverse image under $H$ of this open union contains
$[0,1]\times\{y\}$. Therefore the two points still lie in different
components of $K_z\cap F$ if both lie in $F$. This proves closedness.
$\blacksquare$
