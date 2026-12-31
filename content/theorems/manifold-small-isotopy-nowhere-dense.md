---
name: Small isotopies moving nowhere dense sets on compact manifolds
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.small_isotopy_nowhere_dense
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space in which
every point is the image of $0$ under an open embedding $\mathbb R^m\to X$,
for some fixed $m\ge 1$. Let $K\subseteq X$ be *nowhere dense*, meaning
that its closure has empty interior.

For every $\varepsilon>0$ there is an isotopy $H_t$ starting at the
identity such that
$$
d(H_t(x),x)<\varepsilon\quad(x\in X,\ 0\le t\le 1),\qquad
H_1(x)\ne x\quad(x\in\overline K).
$$
Here each $H_t$ is a homeomorphism and both $H_t(x)$ and $H_t^{-1}(x)$
are continuous in $(t,x)$.

## Proof

Put $U=X\setminus\overline K$. Take an isotopy $G_t$ from the identity
with displacement less than $\varepsilon/4$ whose endpoint fixed points
lie in the interiors of finitely many
[disjoint closed chart boxes](manifold-small-isotopy-boxes.md)
of diameter less than $\varepsilon/4$. No fixed point lies on any box
boundary.

Work in one box. By translation and scaling write it as $e(D)$ where
$e\colon\mathbb R^m\to X$ is an open embedding and $D$ is the closed
unit ball for the maximum norm. Since $U$ is dense, there is an $a$ with
$\|a\|<1/2$ and $e(a)\in U$. Precompose $e$ with
$$
v\longmapsto v+\max(1-\|v\|,0)a.
$$
This map fixes the complement of the open unit ball. Its added term
has Lipschitz constant less than $1/2$, so the inverse equation is a
contraction and the inverse is Lipschitz. The new chart has the same
box and boundary and its centre belongs to $U$.

The [radial compression](manifold-isotopy-move-compact-subset.md)
in these coordinates carries all the fixed points in this box into
$U$. Indeed their coordinates form a compact subset of the open unit
ball. Shrink the radius containing them to one whose closed ball has
image in $U$, interpolating linearly up to the unit sphere. The
resulting homeomorphism fixes the complement of the open box.

Compose these homeomorphisms for all the boxes to obtain $\psi$.
Their supports are disjoint, so $\psi$ and its inverse move points
by less than $\varepsilon/4$. Thus
$H_t=\psi G_t\psi^{-1}$ has displacement less than $3\varepsilon/4$.
Its endpoint fixed points are the images under $\psi$ of the fixed
points of $G_1$, all of which have been carried into $U$. $\blacksquare$
