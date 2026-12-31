---
name: Small maps moving a proper compact subset of a manifold
kind: general
concerns: {properties: [compact, connected, topological-manifold, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.move_compact
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space. Suppose that
for some $m\ge 1$ each point is the image of $0$ under an open embedding
$\mathbb R^m\to X$. Given a compact subset $K$ of $X$, a point
$z\in X\setminus K$ and $\varepsilon>0$, there is a continuous
$f\colon X\to X$, [homotopic](../glossary/homotopy-and-retract.md)
to the identity, such that
$$
d(f(x),x)<\varepsilon\quad(x\in X),\qquad f(x)\ne x\quad(x\in K).
$$

## Proof

*Charts with a common centre.* Use the maximum norm in $\mathbb R^m$.
For any $y\in X$, let $A$ consist of the points sharing an open
Euclidean chart with $y$. This set is open and contains $y$. If
$x\notin A$, take a chart centred at $x$. Its image misses $y$.
A homeomorphism supported in that chart can carry $x$ to any sufficiently
near point. Indeed, in coordinates use
$$
v\longmapsto v+\max(0,1-\|v\|)a
$$
for $\|a\|<1$. This is a homeomorphism since the added term has
Lipschitz constant less than one, so the inverse equation has a unique
solution by contraction and that solution depends continuously on the
right-hand side. The inverse homeomorphism would carry a chart shared
by the nearby point and $y$ to one shared by $x$ and $y$.
Thus $A$ is closed and hence all of $X$.

Taking $x=z$ and translating and rescaling the coordinates, choose
such a chart $e$ with $e(0)=z$ and $y\in e(B(0,1/2))$.
Finitely many of these half balls cover $K$. Intersect the corresponding
closed half balls with $K$ to obtain compact sets to treat in turn.

*Adding one closed half ball.* Suppose arbitrarily small maps homotopic
to the identity already move every point of the union $P$ of the
preceding compact sets. Start with the identity when $P$ is empty.
Fix the next chart $e$ and write $B$ for the closed unit ball and
$S$ for its boundary. For any chosen $0<\delta<1$ we may take a map
$f$ as above, moving every point of $P$, so close to the identity that
$$
f(e(x))=e(x+D(x)),\qquad \|D(x)\|<\delta/2\quad(x\in B).
$$
Indeed $e(B)$ is compact in the image of the open ball of radius $2$,
and the inverse coordinates are uniformly continuous on the image
of the closed ball of radius $2$. Choose $\delta$ first so that
coordinate changes of size less than $\delta$ on $B$ give changes of
size less than $\varepsilon$ in $X$, by uniform continuity of $e$ on
the larger closed ball. Also require $f$ to move points by less than
$\varepsilon$ throughout $X$.

On $B\cap e^{-1}(P)$ the norm of $D$ has a positive lower bound $\eta$.
Use any $\eta>0$ if this set is empty. Approximate $D|_S$ within
$\min(\eta,\delta/2)$ by a map $H\colon S\to\mathbb R^m$ missing $0$.
For example, approximate each component by a polynomial using
Stone–Weierstrass, then translate by an arbitrarily small vector.
The polynomial image of $S$ has $m$-dimensional measure zero since
$S$ is a finite union of faces of dimension $m-1$ and the map is
Lipschitz on each face.

Set $C(ru)=rH(u)$ for $u\in S$, $0\le r\le 1$. This is continuous
at $0$ by boundedness, has norm less than $\delta$ throughout $B$
and has no zero away from $0$. By compactness, $\|C-D\|<\eta$
on some collar $r_0\le\|x\|\le1$ with $1/2<r_0<1$. Use $C$ on
$\|x\|\le r_0$ and interpolate linearly from $C(x)$ to $D(x)$ across
the collar with parameter $(\|x\|-r_0)/(1-r_0)$. The resulting
displacement has norm less than $\delta$. On the collar it differs
from $D$ by less than $\eta$, so it remains nonzero over $P$.

Use this displacement in the chart and leave $f$ unchanged outside
the open unit ball. The boundary values agree, and straight line
interpolation of the displacements gives a homotopy relative to the
exterior. Since $z\notin K$, the new map moves all of $P$ and the
next compact set. It meets the arbitrary bound $\varepsilon$, so
finite induction gives the result. $\blacksquare$
