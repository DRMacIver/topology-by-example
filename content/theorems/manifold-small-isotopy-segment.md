---
name: A small isotopy with fixed points on one coordinate segment
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.small_isotopy_fixed_in_segment
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space in which every
point is the image of $0$ under an open embedding $\mathbb R^m\to X$,
for some fixed $m\ge 2$. Fix a nonzero $v\in\mathbb R^m$.

For every $\varepsilon>0$ there are an isotopy $H_t$ starting at the
identity and an open embedding $e\colon\mathbb R^m\to X$ such that
$$
d(H_t(x),x)<\varepsilon\quad(0\le t\le 1,\ x\in X),\qquad
\{x:H_1(x)=x\}\subseteq\{e(sv):-1\le s\le 1\}.
$$
Each $H_t$ is a homeomorphism, and $H_t(x)$ and $H_t^{-1}(x)$ are
continuous in $(t,x)$. The chart can depend on the isotopy.

## Proof

By the [coincidence theorem](manifold-generic-coincidences.md) with
the identity as comparison map, choose $H_t$ within $\varepsilon$ of
the stationary isotopy whose endpoint fixed set $K$ admits disjoint
open chart box covers of arbitrarily small diameter.

Choose any open embedding $a\colon\mathbb R^m\to X$. The segment
$\{a(sv):-1\le s\le 1\}$ is a nonempty perfect set since it is
homeomorphic to a nondegenerate closed interval. The
[placement theorem](manifold-placement-perfect-set.md) gives a
homeomorphism $\psi$ of $X$ carrying the compact set $K$ into this
segment. Take $e=\psi^{-1}\circ a$. $\blacksquare$
