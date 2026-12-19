---
name: "First homology and small loops under countable dispersion and unique sequential limits"
kind: general
concerns: {properties: [unique-sequential-limits, has-countable-dispersion-set, semilocally-simply-connected], spaces: [circle]}
status: lean
lean: TopologyByExample.DispersionCompact.semiSimple
---
## Statement

A space $X$ with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if $H_1(X;R)$ is finitely generated over a nonzero commutative ring $R$.

## Proof

Suppose every neighbourhood of some $x$ contains the image of a continuous
injection from the circle. Choose such injections $e_j:S^1\to X$ in
succession, marking a point $y_j\ne x$ in each image. Each new image can
avoid all earlier marks since [points are closed](unique-sequential-limits-implies-t1.md).
Let $v_j$ be the image under $e_j$ of the fundamental class in
$H_1(S^1;R)\cong R$.

Suppose $\sum_{j\in F} a_j v_j=0$ for a nonempty finite set $F$ with
all coefficients nonzero. On the disjoint union of the corresponding
circles, take the sum of their fundamental classes with these coefficients.
Its image in $X$ vanishes. By [compact support](unique-limits-dispersion-compact-support.md)
the maps $e_j$ factor simultaneously through maps $g_j:S^1\to K$ and a
single continuous injection $i:K\to X$, where $K$ is compact Hausdorff of
dimension at most one and the relation already holds in $K$.

The maps $g_j$ embed the circles. For $m=\min F$ the point above $y_m$
lies on the $m$th circle and misses all the others. On the $m$th circle
choose a [degree-one map](circle-supported-degree-one.md) to $S^1$
constant at $1$ outside an open arc about that point disjoint from the
other circles. Give all the others the value $1$. These maps agree on
overlaps of the finitely many closed circles, so they form a continuous
map on their union. [Extend it to $K$](circle-extension-dimension-one.md).
The relation maps to $a_m=0$ in $H_1(S^1;R)$, a contradiction.

Thus the $v_j$ are linearly independent. If $H_1(X;R)$ has $k$ generators,
lifting $k+1$ of these classes through a surjection from $R^k$ gives $k+1$
independent vectors in $R^k$, contrary to the strong rank condition for
nonzero commutative rings. Hence each point has a neighbourhood admitting
no continuous injection from the circle. Every loop there
[contracts in $X$ fixing its basepoint](unique-limits-dispersion-loop.md).
$\blacksquare$
