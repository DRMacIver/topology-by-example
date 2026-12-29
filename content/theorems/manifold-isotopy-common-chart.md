---
name: A single chart for the fixed set and the image of a surrounding box
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_common_chart
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space in which every
point is the image of zero under an open embedding $\mathbb R^m\to X$,
for a fixed $m\ge 4$.

There are an isotopy $H_t$ from the identity and an open embedding
$e\colon\mathbb R^m\to X$ such that
$$
\{x:H_1(x)=x\}\subseteq e((-1,1)^m),\qquad
H_1(e([-1,1]^m))\subseteq e(\mathbb R^m).
$$
Each $H_t$ is a homeomorphism of $X$ and $H_t(x)$ and $H_t^{-1}(x)$
are continuous in $(t,x)$. Thus on a closed box containing every
fixed point in its interior the endpoint can be written in a
single system of coordinates.

## Proof

Let $v=(1/2,0,\ldots,0)$. By the
[segment theorem](manifold-isotopy-common-arc.md) there are an
isotopy $H_t$ and a chart $a$ with image $U$ such that all final
fixed points lie in $a([0,v])$ and $H_1$ carries this segment into
$U$. Here $[0,v]=\{sv:0\le s\le 1\}$.

In the maximum norm choose $\delta>0$ so the closed
$\delta$-neighbourhood of $[0,v]$ lies in the open set
$(H_1\circ a)^{-1}(U)$. This is possible by compactness. Define
an affine homeomorphism $D$ of $\mathbb R^m$ by
$$
D(x)=\tfrac12(1+x_1)v+\delta x.
$$
Indeed its linear part is diagonal with positive entries. Its
image of the open unit cube contains $[0,v]$, since the first
coordinate runs from $-\delta$ to $1/2+\delta$ and all the other
coordinates can be zero. On the closed cube the first summand
belongs to $[0,v]$ and the second has norm at most $\delta$.
Consequently $e=a\circ D$ has the same image $U$ and both
required properties. $\blacksquare$
