---
name: Small isotopies with fixed points confined to disjoint chart boxes
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.small_isotopy_boxes
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space. Suppose
that for some $m\ge 1$ every point is the image of $0$ under an open
embedding $\mathbb R^m\to X$. Use the maximum norm on $\mathbb R^m$,
so that closed balls are cubes.

For every $\varepsilon>0$ there is an isotopy $H_t$ of $X$ starting at
the identity with $d(H_t(x),x)<\varepsilon$ for all $t,x$. Here each
$H_t$ is a homeomorphism and both $H_t(x)$ and $H_t^{-1}(x)$ are
continuous in $(t,x)\in[0,1]\times X$. There are finitely many open
embeddings $e_i\colon\mathbb R^m\to X$ and closed balls
$D_i=\overline B(p_i,r_i)\subseteq B(0,1/2)$ of positive radius such
that

* the sets $e_i(D_i)$ are pairwise disjoint and have diameter less than
  $\varepsilon$,
* for every $t$, both $H_t$ and $H_t^{-1}$ take $e_i(D_i)$ into
  $e_i(B(0,1))$,
* every fixed point of $H_1$ belongs to some $e_i(B(p_i,r_i))$.

## Proof

We first separate the fixed points into compact pieces in disjoint open
sets. Inside each set we use a fine grid and move its faces.

*Moving boundaries.* In a chart $e$ consider the boundary $S$ of a cube
in $B(0,1)$. For any continuous $f\colon X\to X$ there is an arbitrarily
small isotopy $J_t$ starting at the identity with $J_1(x)\ne f(x)$ on
$e(S)$. Indeed, extend the inverse coordinates from $e(\overline B(0,1))$
to a continuous $w\colon X\to\mathbb R^m$ by
[Tietze extension](separable-banach-tietze.md). Use
[avoidance on coordinate hyperplanes](isotopy-avoidance-coordinate-hyperplanes.md)
on $S$ with target $w\circ f\circ e$, fixing the complement of the open
unit ball. Transport this isotopy by $e$ and paste with the identity
outside the chart, as in the
[boundary argument](manifold-isotopy-move-compact-subset.md).
Uniform continuity of $e$ on the closed unit ball gives arbitrarily
small displacement in $X$.

This works on any finite union of such boundaries, even in different
charts. If $J_1$ already differs from $f$ on some of the boundaries,
apply the construction on the next one with target $J_1^{-1}\circ f$.
Take the additional isotopy so small that its displacement stays below
a positive lower bound for the displacement of this target on the
previous boundaries. Compose on the right of $J_t$. The displacements
add as upper bounds, so we may keep their sum as small as desired.

*Separating the pieces.* Choose a finite cover by
$U_j=c_j(B(0,1/2))$ in charts $c_j$ and write
$V_j=c_j(\overline B(0,1/2))$. Choose $0<a\le\varepsilon$ so that
the $a$-neighbourhood of each compact $V_j$ lies in $c_j(B(0,1))$.
An isotopy $F_t$ of displacement less than $a/2$ can end without fixed
points on any $V_j\setminus U_j$ by taking the identity as target.
Order the cover and put
$$
W_j=U_j\setminus\bigcup_{k<j} V_k.
$$
These open sets are pairwise disjoint. Each fixed point of $F_1$
belongs to the $W_j$ of its first covering set since it misses all the
boundaries. The intersections of the fixed set with the $W_j$ form a
finite open partition of a compact set, so each is compact.

*Choosing the grid.* Work in the coordinates of $c_j$. Let $K$ be the
compact piece just obtained in $c_j^{-1}(W_j)$. Choose $r>0$ so small
that its $3r$-neighbourhood lies in $c_j^{-1}(W_j)$ and points of the
closed half-ball at distance at most $2r$ have images less than
$\varepsilon$ apart. Round each point of the $r$-neighbourhood of $K$
to a nearest point of $(2r\mathbb Z)^m$ coordinate by coordinate. Only
finitely many centres occur, since this neighbourhood is bounded.
The closed balls of radius $r$ about them cover that neighbourhood and
lie in $c_j^{-1}(W_j)$. Their interiors are disjoint because different
centres are at least $2r$ apart.

*Clearing the faces.* Let $A$ be the union of all the closed cubes in
$X$ obtained in this way. Its interior covers the fixed set of $F_1$.
Take an isotopy $J_t$ starting at the identity, with $J_1$ differing
from $F_1^{-1}$ on every cube boundary. Keep its displacement below
$a/2$ and below a positive lower bound for the displacement of $F_1^{-1}$
on the compact set $X\setminus\operatorname{int} A$.

Then $H_t=F_t\circ J_t$ moves points by less than $a$. The inverse
has the same bound, so both take each cube into its chart's open unit
ball. Every fixed point of $H_1$ lies inside a cube and none lies on a
boundary. In each closed cube the fixed points form a compact subset of
its interior. Shrink the radius slightly, retaining all these points
in the open cube. The resulting closed cubes are pairwise disjoint.
$\blacksquare$
