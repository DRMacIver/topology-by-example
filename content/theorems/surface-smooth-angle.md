---
name: Smoothing an angular coordinate on a regular level
kind: general
concerns: {properties: [compact, normal-hausdorff, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.Atlas.Level.smooth_angle
---
## Statement

Let $X$ be a [normal Hausdorff](../properties/normal-hausdorff.md) space with an atlas
of plane charts on an open subset. Suppose the changes of
coordinates are of class $C^2$. Let $W\subseteq X$ be
[compact](../properties/compact.md) and $f\colon X\to\mathbb R$.
Assume each point of $W$ has a compatible chart $(t,u)$ in the
atlas domain in which $u=f-1$ and $W$ is given by $u=0$.

Suppose $Q\colon X\to S^1$ is continuous at the points of $W$
and maps $W$ bijectively onto $S^1$. There is a map $R$ with
these same properties for which
$$
x\longmapsto f(x)R(x)\in\mathbb C
$$
is a $C^2$ local diffeomorphism in the atlas at every point of $W$.

## Proof

Choose a closed interval $[a,d]$ of the horizontal axis in one
of the given charts and $a<b<c<d$. We will improve the map
over $(b,c)$ while preserving regularity wherever it already
holds on $W$. Finitely many such middle arcs cover $W$.

Use stereographic projection with pole off the $Q$-image of
the closed arc. For example, take the image of a point just
beyond its right endpoint. Choose the sign of the projection
so that the real coordinate $H(t,u)$ of $Q$ restricts on the
arc to a strictly increasing function $h(t)$. This is possible
by continuity and injectivity.

The plane map $fQ$ is a $C^2$ local diffeomorphism at a point
of the arc exactly when $H$ is $C^2$ there and $h'\ne 0$.
Indeed near that point the radius is $1+u>0$, so passing
to longitude and radius minus one is a smooth invertible change
of coordinates. The pair $(H,u)$ has triangular derivative.

Choose a smooth function $\theta$ with values in $[0,1]$, zero
off $(a,d)$, increasing from zero to one on $[a,b]$, identically
one on $[b,c]$ and decreasing to zero on $[c,d]$. Let $L$ be the
increasing affine map from $[a,d]$ onto $[h(b),h(c)]$. Replace
the longitude by
$$
(1-\theta(t))H(t,u)+\theta(t)L(t).
$$
Use the formula in a neighbourhood of the closed arc whose closure
lies in the chart and misses the pole under $Q$. Such a neighbourhood
exists by compactness, normality and continuity at the points of
the arc. Return to the circle by inverse projection and keep $Q$
elsewhere. At every point of $W$ outside the arc the new map
agrees locally with $Q$, since only horizontal coordinates in
$[a,d]$ can be affected. Thus the new map is continuous at all
points of $W$.

On the arc the new longitude is strictly increasing. Indeed, take
$s<t$. If $\theta(s)<\theta(t)$ then $s<b$ and $L(s)\ge h(s)$.
Increasing the weight at $s$ to $\theta(t)$ cannot decrease the
value, and at fixed weight the increase from $s$ to $t$ is strict.
If $\theta(t)<\theta(s)$ then $t>c$ and $L(t)\le h(t)$, so use
the fixed weight $\theta(s)$ first and then decrease it at $t$.
The equal-weight case is immediate. The endpoint values have not
changed, so the arc still has the same image and the whole map
remains bijective on $W$.

On $(b,c)$ the new longitude is locally $L(t)$. At any point of
the arc where the old map passed the derivative test, the new
longitude is still $C^2$ and its horizontal derivative is
$$
(1-\theta)h'+\theta L'+\theta'(L-h).
$$
The first two terms give a positive convex combination. This
uses $h'>0$ by monotonicity and nonvanishing, including at the
endpoints by the one-sided inequalities. The last term is
nonnegative by the choice of $L$. This proves the improvement
and allows the finite iteration. $\blacksquare$
