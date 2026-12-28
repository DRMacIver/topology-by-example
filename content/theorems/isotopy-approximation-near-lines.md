---
name: Ambient approximation supported near finitely many lines
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.OnLines.approximate_locally
---
## Statement

Equip $\mathbb R^m$ with the maximum norm, with $m\ge 4$.
Let $G$ be a [compact](../properties/compact.md) subset of a finite
union of affine lines. Suppose $f\colon G\to\mathbb R^m$ is continuous
and $\|f(x)-x\|\le A$ throughout $G$, where $A>0$.

For every $\varepsilon>0$ there is an isotopy $H_t$ of $\mathbb R^m$
starting at the identity, fixing every point at distance at least $8A$
from all points of $G$, such that
$$
\|H_t(y)-y\|\le 2A\qquad(y\in\mathbb R^m,\ 0\le t\le 1),\qquad
\|H_1(x)-f(x)\|<\varepsilon\qquad(x\in G).
$$
Each $H_t$ is a homeomorphism, and $H_t(y)$ and $H_t^{-1}(y)$ are
continuous in $(t,y)$.

## Proof

Use the first two steps of the
[approximation in a cube](isotopy-approximation-on-lines.md).
Approximate $a(x)=f(x)-x$ by $b(x)$ to within $\varepsilon/4$ on
$G$ with $\|b(x)\|\le\|a(x)\|$ and with graph in finitely many affine
lines. Choose $E=I+D$ with
$$
\|D\|\le\min(1/2,\varepsilon/(4A))
$$
so that when adding the coordinates of $b(x)$ successively to $Ex$,
the other coordinates determine $x$ at each step.

At one such step write the current point as $u(x)=(r(x),z(x))$,
with $r$ the coordinate to be changed. This point is within $A$
of $Ex$. The map $z$ embeds $G$ as a compact subset of the base.
Extend $r$ as a continuous function $s$ of $z$ over the whole base.
Extend the required shift to a continuous $v$ on the base with
$|v|\le A$, using the Tietze extension theorem. Multiply $v$ by a
continuous cutoff in $[0,1]$ equal to one on $z(G)$ and zero unless
$(s(z),z)$ lies within distance strictly less than $A$ of some
$u(x)$. Such a cutoff exists since the latter condition defines an
open neighbourhood of $z(G)$.

Now use the shift
$$
(R,z)\longmapsto
\left(R+t\max\left(1-\frac{3|R-s(z)|}{4A},0\right)v(z),z\right).
$$
This is the same fibrewise isotopy as in the cube after centring
each fibre at $s(z)$ and changing scale by $4A$. It adds the
prescribed shift at time one and moves each point by at most $A$.
A moving point satisfies $|R-s(z)|<2A$, so it lies within $3A$ of
a point of the current graph and hence within $4A$ of $E(G)$.

Compose these isotopies in coordinate order at the same time $t$.
The result $F_t$ moves each point by at most $A$, since each
coordinate changes at most once. Every step fixes points at distance
at least $4A$ from all of $E(G)$. The bound $\|E^{-1}\|\le 2$ shows
that $H_t=E^{-1}F_tE$ has the required size and fixes points at
distance at least $8A$ from all of $G$. Finally,
$$
\|H_1(x)-f(x)\|
\le 2\|b(x)-Ea(x)\|
< 2(\varepsilon/4+\|D\|A)\le\varepsilon
\qquad(x\in G).
$$
$\blacksquare$
