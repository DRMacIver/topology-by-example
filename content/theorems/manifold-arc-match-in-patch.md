---
name: Exact matching of arcs while fixing the complement of a patch
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.OnChartLines.match_in_patch
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space such
that every point is the image of zero under an open embedding
$\mathbb R^m\to X$, for a fixed $m\ge4$. Let $O$ be open in $X$ and
let $b,c\colon I=[0,1]\to X$ be embeddings on
[chart lines](manifold-small-isotopy-match.md). Suppose
$$
b^{-1}(X\setminus O)=c^{-1}(X\setminus O)=S,\qquad b|_S=c|_S.
$$
Assume there is a chart $e\colon\mathbb R^m\to X$ whose image $U$
contains $c(I)$, with the following property. At each $s\in\partial S$
there is an open neighbourhood $T$ of $e^{-1}c(s)$ in $\mathbb R^m$
such that $T\cap e^{-1}(O)$ is convex. The boundary here is relative
to $I$.

Suppose $c$ can be approximated uniformly by maps $J_1\circ b$,
where $J_t$ is an isotopy of $X$ from the identity fixing
$X\setminus O$ pointwise. Then there is such an isotopy $H_t$
with $H_1\circ b=c$ exactly. In each isotopy the maps at all times
are homeomorphisms, and both the maps and their inverses are jointly
continuous in time and point.

## Proof

Let $Y$ consist of the continuous maps $a\colon I\to U$ with
$a|_S=c|_S$ and $a(I\setminus S)\subseteq O$. Use the uniform
metric on $Y$. We first show that for an embedding $a\in Y$ on chart
lines, an arbitrarily small ambient motion suffices to approximate
any sufficiently close $g\in Y$. We require this motion to fix the
complement of $U\cap O$.

*Interpolation in the patch.* In the coordinates of $e$, every
point of $a(\overline{I\setminus S})$ has an open neighbourhood
whose intersection with the patch is convex. This follows from the
hypothesis at the boundary and from openness elsewhere. A Lebesgue
number for this cover gives $\rho>0$ such that near any $a(s)$
with $s\notin S$, two patch points within $\rho$ of $a(s)$ can
be joined by the straight segment in the patch.

Fix a displacement bound $\varepsilon>0$. As in
[relative matching along a line](manifold-relative-arc-match.md),
cover the arc by two open regions $W_1,W_2$ in $X$ whose components
have diameter less than $\varepsilon/2$. Take a continuous weight
$\alpha\colon I\to I$ such that the supports of $\alpha$ and
$1-\alpha$ lie in $a^{-1}(W_1)$ and $a^{-1}(W_2)$ respectively.
Work with the maximum norm in the chart. Take $0<6r<\rho$ so small
that over either support the ball of radius $6r$ about $a(s)$ lies
in the corresponding region. Compactness gives both margins.

If $g$ is sufficiently close to $a$ then their coordinates differ
by less than $r$ uniformly. Interpolate from $a(s)$ to $g(s)$
for the fraction $\alpha(s)$ of the straight segment, obtaining
$q(s)$. Wherever this step moves a point, the entire track lies
in $U\cap O\cap W_1$.

*Approximation in two steps.* For $0<\tau<r$, approximate $q$ by
an image $a'$ of $a$ under an isotopy fixing the complement of
$U\cap O\cap W_1$, with coordinate error less than $3\tau$.
Indeed the parameters with change at least $\tau$ form a compact
set. On a compact neighbourhood of this set the straight tracks
still lie in the required open region. Run these tracks with a
continuous time cutoff equal to one on the set and zero outside
the neighbourhood. This gives endpoint error at most $\tau$ and
all nonconstant tracks lie in a compact subset of the region.
[Ambient approximation along a homotopy](manifold-homotopy-on-lines.md)
gives the assertion. Compactness allows arbitrarily accurate
approximation to be measured in either metric.

We still have $a'\in Y$ on chart lines, since the ambient motion
preserves the region and transports a chart for the original arc.
Where the distance from $a'(s)$ to $g(s)$ is at least $3\tau$,
we have $q(s)\ne g(s)$, so $\alpha(s)\ne1$ and $s\notin S$.
The two points are within $4r$ of $a(s)$ and belong to the patch.
Their segment therefore lies in $U\cap O\cap W_2$. Apply the same
approximation argument with threshold $3\tau$ to obtain coordinate
error less than $9\tau$ at the endpoint. The two motions together
move points by less than $\varepsilon$, since during each motion
every moving point stays in a single component of its region.
Taking $\tau$ arbitrarily small proves the local assertion.

*Matching.* Let $E$ be the complete metric space of isotopies from
the identity fixing the complement of $U\cap O$, with the maximum
of the uniform distances on forward and inverse maps. For each
embedding $a\in Y$ on chart lines, the evaluation
$$
f_a\colon E\longrightarrow Y,\qquad F\longmapsto F_1\circ a
$$
is continuous. The closure of the image of each open ball contains
a neighbourhood in $Y$ of the image of its centre. Indeed the arc
at the centre still belongs to $Y$ and lies on chart lines. Apply
the local assertion there, using uniform continuity of the inverse
family to keep the corrected isotopy in the ball.

By hypothesis we can take $a=J_1\circ b$ so close to $c$ that
$a(I)\subseteq U$ and $a$ lies in the closure of the image under
$f_c$ of the unit ball about the stationary isotopy. Here $a\in Y$
because $J_t$ fixes the complement of $O$. The
[alternating corrections argument](manifold-small-isotopy-match.md)
gives $F,G\in E$ with $F_1a=G_1c$. It uses completeness only for
$E$. Now take $H_t=G_t^{-1}F_tJ_t$. $\blacksquare$
