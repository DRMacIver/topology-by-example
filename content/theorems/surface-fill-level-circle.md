---
name: Filling a regular level circle by a chart
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.Atlas.Level.fill_chart
---
## Statement

Let $\varphi$ be a plane homeomorphism, $B$ the open unit disc and
$W=\varphi(S^1)$. Suppose an open neighbourhood of $W$ has an atlas
of plane charts with $C^2$ changes of coordinates. Assume there is
$f\colon\mathbb C\to\mathbb R$ such that each point of $W$ has a
compatible chart in the atlas domain in which $f-1$ is the vertical
coordinate and $W$ is the horizontal axis.

There is a single plane chart on an open neighbourhood of
$\varphi(\overline B)$ compatible with the given atlas everywhere
in the chart domain outside $\varphi(\overline B)$.

## Proof

Take a [smooth coordinate along the circle](surface-loop-coordinate.md)
$F$ mapping $W$ bijectively onto $S^1$. This map is a $C^2$ local
diffeomorphism in the atlas near $W$. It is injective on a whole
neighbourhood of $W$. Indeed the relation
$$
F(x)=F(y)\ \Longrightarrow\ x=y
$$
holds near each pair in $W\times W$, by local injectivity on the
diagonal and continuity and distinct values elsewhere. By compactness
the relation holds on the square of some neighbourhood of $W$.
Shrink this neighbourhood so that $F$ never vanishes there.

For some $r>1$, the map $G=F\varphi$ is therefore continuous
and injective on $1\le |z|<r$. The image of the open annulus
$1<|z|<r$ is connected and disjoint from $S^1$. If it lies
inside the unit circle, replace $F$ by $1/F$ on the neighbourhood
and change $G$ accordingly. Thus $|G(z)|>1$ on the open annulus.

Extend $G$ over the unit disc by $G(tz)=tG(z)$ for $|z|=1$
and $0\le t\le1$. This is a continuous injection of the open
$r$-disc, hence a homeomorphism onto an open set by invariance
of domain. Compose it with $\varphi^{-1}$ to obtain the chart.
Outside $\varphi(\overline B)$ it is precisely $F$, with the
possible inversion, so the inverse function theorem gives the
required compatibility. $\blacksquare$
