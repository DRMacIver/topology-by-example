---
name: Cancellation of two opposite affine fixed points in a chart
kind: general
concerns: {properties: [compact, cw-complex, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.remove_pair
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric
[CW-complex](../properties/cw-complex.md) locally homeomorphic to
$E=\mathbb R\times\mathbb R\times\mathbb R^n$ with $n\ge2$.
Let $f$ be a homeomorphism of $X$ isotopic to the identity.
Suppose there is an open embedding $e\colon E\to X$ and a convex
open set $U\subseteq E$ such that $f(e(U))\subseteq e(E)$.
Suppose further that the fixed set is $e(S)$ for a finite set
$S\subset U$ and that $f$ is affine in the chart near each fixed point.

Let $x,y\in S$ be distinct with no member of $S$ on their open
segment. For some [finitely additive distribution of the Lefschetz number](lefschetz-finite-additivity.md)
$I$, suppose
$$
I(\{e(x)\},f)=-1,\qquad I(\{e(y)\},f)=1.
$$
Then there is a homeomorphism isotopic to the identity satisfying
the same chart, image and affine conditions with fixed set
$e(S\setminus\{x,y\})$.

## Proof

*The working strip.* Use affine coordinates $(s,z,w)$ making
$x=(0,0,0)$ and $y=(1,0,0)$. Write
$$
c(s)=\tfrac14\min(s,1-s),\quad
\alpha(s)=(s,0,0),\quad \beta(s)=(s,c(s),0).
$$
The lower edge $B=\alpha([0,1])$ lies in $U$ by convexity.
By choosing the transverse scale sufficiently small we can
ensure that the strip $0\le s\le1$, $0\le z\le c(s)$, $w=0$
misses the finite set $F=S\setminus\{x,y\}$.

*Changing the endpoint germs.* At each endpoint the
[linear reduction](manifold-affine-fixed-point-index.md)
gives a polygonal path of regular matrices ending in a block
diagonal map with blocks $r,\lambda,T$. Here $\lambda=\pm1/2$,
$\|T\|\le1/2$ in the maximum norm and $r=2$ on the left,
$r=1/2$ on the right, by the prescribed signs. Put $\sigma=1$
on the left and $\sigma=-1$ on the right. In the first two
coordinates append the segment from $\operatorname{diag}(r,\lambda)$ to
$$
\begin{pmatrix}1&1/4\\ \sigma/4&\lambda\end{pmatrix}.
$$
The determinant along this segment has the sign of $\lambda$,
since the first diagonal entry is at least $1/2$ and the product
of the off-diagonal entries has magnitude at most $1/16$.
The determinant of the difference from the identity is
$(1-t)(1-r)(1-\lambda)-\sigma t^2/16$, nonzero throughout.

We can realize these changes by homeomorphisms. Subdivide each
regular segment finely enough that for consecutive matrices $A,D$
we have $\|A^{-1}D-1\|<1/4$. In centred coordinates precompose by
$$
v\longmapsto v+\rho(\|v\|)(A^{-1}D-1)v,
$$
where $\rho$ is one up to half the radius of a small ball of
linearity, then decreases linearly to zero at the boundary and
stays zero outside. The map $v\mapsto\rho(\|v\|)v$ is
$3$-Lipschitz, by expanding the difference with the shorter
vector multiplying the difference of the weights. Thus the
perturbation of the identity has Lipschitz constant less than
one. The contraction mapping theorem gives a homeomorphism,
isotopic to the identity by scaling the perturbation. The
intermediate formulas for the composite lie on the regular
segment, so no new fixed point appears. Use successively
smaller balls inside $U$ away from all other fixed points.

Write $f$ for the resulting map. Near each endpoint its formula is
$$
(s,z,w)\longmapsto(s+z/4,c(s)+\lambda z,Tw).
$$
In particular $f\alpha=\beta$ near the ends, where we suppress
the chart in our notation.

*Matching the arcs.* First arrange that $f(B)$ meets $B$ only
at the endpoints. All other contacts lie in a compact part of
the open edge, away from the fixed set. Apply
[disjunction of two chart segments](manifold-disjunction-on-flats.md)
to the image of a closed middle subinterval and $B$, in the
charts $fe$ and $e$. Use a postcomposition supported in a patch
of the chart where $d(f(u),u)$ is bounded below by a positive
constant. Take the motion smaller than this bound. A new fixed
point would have to lie in the patch and would violate the bound.
We can leave the two short end arcs unchanged, since $f$ is
injective and they miss the compact set of unwanted contacts.

Choose small disjoint closed boxes at $x,y$ in the maximum norm.
The arcs $f\alpha$ and $\beta$ miss $F$ and agree until well
after they exit either box. Indeed the endpoint formulas apply
on fixed collars, and the compact remaining arcs miss $x,y$.
Both arcs are embeddings on chart lines, the second one being
polygonal. Use [ambient approximation outside the boxes](manifold-arc-approximation-boxes.md)
with the lower edge and $F$ also protected. The patch is locally
a half-space at each exit point of $\beta$, since the arc there
has slope of magnitude $1/4$ and crosses the interior of a box
face. Hence [exact matching in a patch](manifold-arc-match-in-patch.md)
gives a homeomorphism $g$ fixing the boxes, $B$, $F$ and the
outside of the chart pointwise, with $gf\alpha=\beta$. Replace
$f$ temporarily by $gfg^{-1}$. This preserves the fixed set and
endpoint formulas, and now $f\alpha=\beta$ on all of $[0,1]$.

*Controlling the transverse coordinates.* To use
[strip cancellation](manifold-strip-cancellation.md), we want
the first and last coordinates of a point near $B$ to agree
with those of its image only on the axis. The endpoint formulas
already give this near the ends. In the middle, a change of
coordinates will dominate the variation of $f$.

Take $0<r<1/4$ small enough that the endpoint formulas hold
in neighbourhoods of the two closed end intervals of length $r$.
Take $R>0$ sufficiently small that
$$
r\le s\le1-r,\qquad \max(|z|,\|w\|)\le R
$$
defines a cylinder missing $F$ and $\beta([0,1])$. For small
$t\ge0$ put
$$
\mu(t)=\max_{\substack{0\le s\le1\\\max(|z|,\|w\|)\le t}}
\|f(s,z,w)-\beta(s)\|,\qquad \nu(t)=t+\mu(t).
$$
The chart contains all these images for small $t$ by compactness.
Scaling the transverse unit ball shows that $\mu$ is continuous.
It is nondecreasing and $\mu(0)=0$. Extend it constantly beyond
a small positive threshold.

Define a homeomorphism $K$ supported in the cylinder in two steps.
First change the radius $t=\|w\|$ along each ray to
$$
\max\{t,\min\{\nu(t),(t+a)/2\}\},\qquad
a=\min\{s-r,1-r-s,R-|z|,R\}.
$$
This strictly increasing function fixes zero and is the identity
for $t\ge a$. Write $w'$ for the resulting vector. Next change
$s$ to
$$
s-\operatorname{sgn}(z)\min\{\nu(|z|),b\},\qquad
b=\tfrac12\max\{0,\min\{s-r,1-r-s,R-\max(|z|,\|w'\|)\}\}.
$$
For fixed $z,w'$ the correction is $1/2$-Lipschitz in $s$,
so this too gives a homeomorphism. Both maps fix the lower
edge and are the identity near the upper edge.

Conjugate $f$ by $K$. For $p=(s,z,w)$ near $B$, the new
map sends $Kp$ to $f(p)$, since $f(p)$ is outside the cylinder.
Near each interior point of the middle interval $r<s<1-r$ the
two changes have full sizes $\nu(\|w\|)$ for the new radius and
$\nu(|z|)$ for the horizontal displacement. If
$t=\max(|z|,\|w\|)>0$, at least one of these is $\nu(t)>\mu(t)$.
Thus $Kp$ and $f(p)$ cannot agree in both the first and last
coordinates. On the end intervals, including the transitions,
the new radius is at least $\|w\|$ while $\|Tw\|\le\|w\|/2$.
The horizontal change has weak sign opposite to $z$, whereas
$f$ changes $s$ by $z/4$. Agreement again forces $w=z=0$.
On the axis just beyond either end the vertical image coordinate
$c(s)$ is negative.

*Removal.* The lower edge still maps to the upper edge and the
strip has no other fixed points. The preceding estimates give
all the hypotheses for [strip cancellation](manifold-strip-cancellation.md).
It removes the two endpoints by postcomposition with an isotopy
supported in the chart and stationary at its endpoint near all
remaining fixed points.

Undo the two temporary conjugations. They fixed the endpoints,
so this just conjugates the cancelling isotopy, retaining its
support in the chart and its final identity germ near the
surviving fixed points. The permanent precompositions were
supported in $e(U)$ and the postcompositions in $e(E)$. Thus
the image of $e(U)$ still lies in the chart, and the remaining
fixed points still have affine germs. $\blacksquare$
