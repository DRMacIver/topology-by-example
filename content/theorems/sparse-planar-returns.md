---
name: At most three visits to a planar compact set in a finite time interval
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.PlaneReturns.sparse_returns
---
## Statement

Let $f$ be a homeomorphism of a [compact](../properties/compact.md)
metric space $X$. Let $e\colon\mathbb R^3\to X$ be an open embedding
and $D$ a compact subset of $e(\mathbb R^2\times\{0\})$. Fix a natural number $N$ and an open
set $U$ containing
$$
 \bigcup_{n=1}^N \bigl(f^n(D)\cap D\bigr).
$$
For every $\varepsilon>0$ there is an isotopy $H_t$ starting at the
identity, supported in a compact subset of $U$, moving every point
by less than $\varepsilon$ throughout, such that $g=H_1f$ has
the following properties.

* No point of $D$ has period at most $N$.
* For each $x\in X$ at most three of the times $i=0,\ldots,N$
  have $g^i(x)\in D$.

## Proof

Choose an open neighbourhood $W$ of the displayed compact union with
$\overline W\subseteq U$. Work in the space of isotopies starting at the
identity and fixing $X\setminus W$ pointwise, with uniform convergence
of the maps and their inverses. At each stage write $g=H_1 f$.
For all isotopies sufficiently close to the stationary one,
$g^n(D)\cap D\subseteq W$ for $1\le n\le N$, by compactness.

We will impose finitely many conditions, each open in the pair
$(H,x)$, for every $x\in D$. Imposing one on a compact subset of $D$
gives an open set of isotopies. Suppose that near a given isotopy
each point of $D$ has a compact relative neighbourhood on which the
condition can be secured by an arbitrarily small change of any nearby
isotopy. Take a finite subcover by the relative interiors and intersect
the corresponding neighbourhoods of the given isotopy. The finitely
many open dense sets in this intersection have dense intersection.
This proves that the condition can be secured on $D$ by an arbitrarily
small change, preserving all previous open conditions.

First exclude periods $n=1,\ldots,N$ in order. If $g^n(x)=x$ for
$x\in D$, then $x\in W$ and the first $n$ points of its orbit
are distinct. Take a small chart ball $V$ about $x$ with closure in
$W$ disjoint from its first $n-1$ positive images. These disjointness
conditions persist for nearby maps. For such a map, again denoted by
$g$, and a compact relative neighbourhood $K$ of $x$ in $D\cap V$,
take an arbitrarily small isotopy $A_t$ supported in $V$ with
$A_1(y)\ne g^n(y)$ on $K$.

Indeed, the compact set of $y\in K$ with $g^n(y)=y$ has a compact
relative neighbourhood in $K$ mapped into the chart by $g^n$.
Extend the coordinate functions there to all of coordinate space
by the Tietze extension theorem. Apply
[avoidance on coordinate hyperplanes](isotopy-avoidance-coordinate-hyperplanes.md)
to this neighbourhood in coordinates, with support inside a smaller
ball whose closure lies in $V$. On the rest of $K$ outside the relative
interior a sufficiently small change preserves the inequality. Uniform
continuity on the closed ball gives smallness in $X$. Postcomposing by
$A_1^{-1}$ only affects the last of the $n$ steps from each $y\in K$,
so the new $n$th iterate has no fixed point there.

We next need a way to move a planar compact set $K$ in a chart
ball $V$ towards three dense open sets $U_1,U_2,U_3$. There are
arbitrarily small isotopies $A,B,C$ supported in $V$ such that
each $y\in K$ satisfies at least one of
$$
 A_1(y)\in U_1,\qquad B_1(y)\in U_2,\qquad C_1(y)\in U_3.
$$
In coordinates take three translates of a sufficiently fine cubical
grid. Use a common shift in all coordinates of each grid, choosing
the three shifts so that the three sets of wall coordinates are
pairwise disjoint and all omit zero. Each point of the plane
$x_3=0$ lies on walls of at most two grids, one for each free
coordinate. The interiors of cubes with closure in $V$ therefore
cover $K$. Shrink this finite cover of $K$ to a compact cover.

For each grid compress the compact pieces in its open cubes into
the corresponding dense open set. In fact one can identify an
open cube with $\mathbb R^3$ taking any prescribed target point
to zero. In these coordinates a radial homeomorphism equal to
the identity outside a large ball shrinks a ball containing the
piece into any given neighbourhood of zero. Combine the changes
on each grid using their disjoint supports. The displacement in
chart coordinates is bounded by the cube diameter. The Alexander
isotopy, scaling down about the centre of $V$ and using the identity
outside the scaled ball, preserves this bound. Uniform continuity
on the closed chart ball gives the assertion.

Finally fix $0<i<j<k\le N$. If $x,g^i(x),g^j(x),g^k(x)$ all lie
in $D$, the points $g^s(x)$ for $0\le s\le k$ are distinct by
injectivity and the exclusion of short periods. Choose a small
chart ball $V$ about $x$ whose closed images at these times
$0,\ldots,k$ are pairwise disjoint, with the images at $i,j,k$
in $W$. This persists for nearby maps. Take a compact relative
neighbourhood $K$ of $x$ in $D\cap V$. For any such nearby $g$ apply
the preceding construction with targets
$g^{-i}(X\setminus D),g^{-j}(X\setminus D),g^{-k}(X\setminus D)$.
They are dense since $D$ has empty interior.

Postcompose $g$ by the product of
$$
 g^i A_1 g^{-i},\qquad
 g^j B_1 A_1^{-1}g^{-j},\qquad
 g^k C_1 B_1^{-1}g^{-k}.
$$
These changes have disjoint supports in $W$, and the same formulas
with parameter $t$ give an arbitrarily small isotopy by uniform
continuity. From any $y\in K$ the altered orbit runs through the
successive images of $V$. The corrections telescope, giving
$g^i A_1(y),g^j B_1(y),g^k C_1(y)$ at the three specified times.
At least one misses $D$. We can therefore impose this open condition
over all of $D$, and repeat for the finitely many triples.
Any four visits in the time window would violate one of the
conditions by counting from the first visit. $\blacksquare$
