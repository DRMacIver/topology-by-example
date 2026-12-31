---
name: Ambient matching of arcs relative to a compact subset of a line
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.OnChartLines.match_relative
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space in which
every point is the image of zero under an open embedding
$\mathbb R^m\to X$, for a fixed $m\ge 4$. Fix such a chart $e$, put
$U=e(\mathbb R^m)$ and let $L$ be a compact subset of $\mathbb Rv$
for a vector $v\in\mathbb R^m$ having at least one zero coordinate.

Let $b,c\colon I=[0,1]\to U$ be embeddings on
[chart lines](manifold-small-isotopy-match.md). Each may use its
own chart. Suppose that whenever either $b(s)$ or $c(s)$ belongs
to $e(L)$, we have $b(s)=c(s)$.

There is an isotopy $H_t$ of $X$ from the identity fixing
$(X\setminus U)\cup e(L)$ pointwise throughout, with $H_1\circ b=c$.
Both $H_t(y)$ and $H_t^{-1}(y)$ are continuous in $(t,y)$.

## Proof

*Approximation with prescribed values.* Put $S=b^{-1}(e(L))$.
First let $g\colon I\to U$ be any continuous target agreeing with
$b$ on $S$. Work in the coordinates of $e$ and use the maximum
norm. We can approximate $g$ uniformly by images of $b$ under
isotopies of the required kind.

Indeed, interpolate linearly from $b$ to $g$. For $\tau>0$ let
$D$ be the compact set of parameters where the change has length
at least $\tau$. Choose a closed neighbourhood $A$ of $D$ disjoint
from $S$. On $I\times A$ perturb the interpolation by less than
$\tau$ to avoid $L$, keeping the whole initial edge fixed. To see
this, approximate the map on the full square by a piecewise affine
map on a fine triangulation. A small translation makes every
triangle miss $\mathbb Rv$, since each triangle excludes translations
in an affine subspace of dimension at most three. Blend this
approximation with the original map by a continuous weight equal
to one on a closed neighbourhood of the original contacts in
$I\times A$ and zero on the initial edge. Off that neighbourhood
in $I\times A$ there was a positive margin, so sufficiently close
approximation preserves avoidance there.

Run each perturbed track for a continuous fraction of its duration,
equal to one on $D$ and zero off $A$. The endpoint error is less
than $2\tau$, and all nonconstant tracks lie in a compact subset of
$U\setminus e(L)$. Apply
[ambient approximation along a homotopy](manifold-homotopy-on-lines.md)
to obtain the desired approximation. Moreover, if the straight
tracks over $D$ stay in an open set $W$, we can keep the isotopy
fixed outside $W$ as well. Just choose $A$ sufficiently small and the
perturbation sufficiently close for the tracks over $A$ to stay in $W$.
Compactness converts sufficiently accurate uniform approximations
between chart and ambient metrics in either direction.

*Small motions for close targets.* Fix $\varepsilon>0$. Cover the
arc by two open sets $W_1,W_2$, each having all connected components
of diameter at most $\varepsilon/3$. For this, extend the inverse
parameter of $b$ continuously to $p\colon X\to I$ by Tietze's theorem.
Take $\delta>0$ so that parameters less than $\delta$ apart have
images under $b$ less than $\varepsilon/9$ apart. In the region
$d(x,b(p(x)))<\varepsilon/9$, remove the levels
$p(x)\in\delta\mathbb Z$ to get $W_1$, and instead remove
$p(x)\in\delta(\mathbb Z+1/2)$ to get $W_2$. A point track of an
isotopy fixing the complement of $W_i$ cannot leave its component,
so each such isotopy moves points less than $\varepsilon/2$.

Choose a continuous weight $\lambda\colon I\to I$ with
$\operatorname{supp}\lambda\subseteq b^{-1}(W_1)$ and
$\operatorname{supp}(1-\lambda)\subseteq b^{-1}(W_2)$. For $g$
sufficiently close to $b$, approximate the interpolation at time
$\lambda(s)$ by a first isotopy fixed outside $W_1$. The resulting
arc $b'$ still lies on chart lines and has the same contacts with
$e(L)$. Outside $\operatorname{supp}(1-\lambda)$ it is as close
to $g$ as desired. Thus for a second application with threshold
$\tau$, we can arrange that all straight tracks of length at least
$\tau$ from $b'$ to $g$ lie in $W_2$. Indeed their parameters belong
to that compact support, and the original arc there has a positive
margin inside $W_2$. The second isotopy gives arbitrarily accurate
approximation while the two together move points less than
$\varepsilon$.

*Matching.* Let $E$ be the complete space of isotopies from the
identity fixing $(X\setminus U)\cup e(L)$, with the larger of the
uniform distances on forward and inverse maps. In the uniform space
of continuous maps agreeing with $b$ on $S$, consider
$f(F)=F_1\circ b$ and $g(G)=G_1\circ c$ for $F,G\in E$.
For both maps the closure of the image of each open ball contains
a neighbourhood of the image of its centre. In fact the centre
gives an arc in $U$ with the same prescribed contacts. Apply the
small motion argument to this arc. Postcomposition by sufficiently
small motions stays in the ball by uniform continuity of the
inverse family at its centre.

Start with $G$ stationary. By the first approximation argument
choose $F$ so that $f(F)$ belongs to the closure of the image
under $g$ of the unit ball about $G$. The
[alternating corrections argument](manifold-small-isotopy-match.md)
now gives $F',G'\in E$ with $f(F')=g(G')$. Take
$H_t=(G'_t)^{-1}F'_t$. $\blacksquare$
