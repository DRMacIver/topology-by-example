---
name: An isotopy moving every point of a proper compact subset of a manifold
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.move_compact_isotopy
---
## Statement

Let $X$ be a nonempty [connected](../properties/connected.md) metric
space. Suppose that for some $m\ge 1$ every point is the image of $0$
under an open embedding $\mathbb R^m\to X$. Given a
[compact](../properties/compact.md) set $K\subseteq X$ and a point
$z\in X\setminus K$, there is an isotopy $F_t$ of $X$ starting at the
identity such that $F_1(x)\ne x$ for every $x\in K$.

Here each $F_t$ is a homeomorphism and both $F_t(x)$ and
$F_t^{-1}(x)$ are continuous in $(t,x)\in[0,1]\times X$.

## Proof

We cover $K$ by finitely many coordinate balls centred at $z$. For each
new ball we first move its boundary, then compress any remaining fixed
points in the ball into a neighbourhood of $z$ disjoint from $K$.

*Choosing the balls.* For a given $y$, the set of points sharing a chart
with $y$ is open and contains $y$. It is also closed, by the
[common chart argument](manifold-move-compact-subset.md). Indeed, a
chart centred at a point outside this set misses $y$. A homeomorphism
fixing the complement of that chart can move its centre to any nearby
point. Pulling back a shared chart would then give one at the centre.
Thus connectedness gives a chart containing $y$ and $z$.

Use the maximum norm and write $B$ for the open unit ball,
$D$ for the closed ball of radius $1/2$ about $0$ and $S$ for its
boundary. By translating and rescaling, take the chart $e$ to satisfy
$e(0)=z$ and $y\in e(\operatorname{int}D)$. Finitely many such open
sets cover $K$. We treat the corresponding compact sets $K\cap e(D)$
in turn.

*Moving a boundary.* Start with the stationary isotopy. Suppose the
current isotopy $F_t$ ends without fixed points on the union $P$ of
the sets treated so far, and take the next chart $e$. Set $f=F_1^{-1}$.
The displacement of $f$ has a positive lower bound on $P$ by compactness,
with any positive bound serving if $P$ is empty.

On the closed set $e(\overline B)$ extend the inverse coordinates to a
continuous $w\colon X\to\mathbb R^m$ by
[Tietze extension](separable-banach-tietze.md), using
[normality of metric spaces](metrizable-implies-perfectly-normal.md).
Since $m\ge1$, the sphere $S$ lies in finitely many coordinate
hyperplanes. Use a [small isotopy](isotopy-avoidance-coordinate-hyperplanes.md)
$H_t$ of $\mathbb R^m$ starting at the identity, fixing the complement
of $B$ and satisfying
$$
H_1(u)\ne w(f(e(u)))\qquad(u\in S).
$$
Each $H_t$ preserves $B$ since it fixes its complement. In the chart
use $h_t(e(u))=e(H_t(u))$ and elsewhere the identity. Pasting on
$e(\overline B)$ and $X\setminus e(B)$ gives an isotopy, as the same
argument applies to the inverses. Uniform continuity of $e$ on
$\overline B$ lets us take $H_t$ so small that $h_t$ moves every point
by less than the chosen lower bound.

Now $G_t=F_t\circ h_t$ ends without fixed points on $P\cup e(S)$.
Indeed $h_1$ differs from $f$ on $P$ by the bound. Equality at $e(u)$
for $u\in S$ would give $H_1(u)=w(f(e(u)))$ by applying $w$.

*Compressing the fixed set.* The coordinates of the fixed points of
$G_1$ in $e(D)$ form a compact subset of the interior of $D$. Choose
$0<b<1/2$ with all those coordinates of norm at most $b$, and choose
$0<c<1/2$ so that $e(\overline{B(0,c)})$ misses $K$. In the chart
change the radius by the increasing piecewise linear homeomorphism
sending $0,b,1/2$ to $0,c,1/2$ respectively and fixing all larger
radii. Keep each direction unchanged. This defines a homeomorphism
$\psi$ of $X$ by taking the identity off $e(D)$.

The isotopy $\psi G_t\psi^{-1}$ starts at the identity. The fixed
points of its last map are the images under $\psi$ of those of $G_1$.
Those in $e(D)$ now miss $K$ and those outside $e(D)$ are unchanged.
Thus the new endpoint moves all of $P\cup(K\cap e(D))$. Finite induction
gives the desired isotopy. $\blacksquare$
