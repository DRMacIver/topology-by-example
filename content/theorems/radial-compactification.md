---
name: Radial compactification with displacement control
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.FixedPointIndex.TorusTrick.compactify_controlled
---
## Statement

Let $H$ be a homeomorphism of a real normed space $V$ with
$\|H(x)-x\|\le M$ everywhere. Given $0<r<R$, there is a homeomorphism
$G$ of $V$ such that

* $G(x)=x$ when $\|x\|\ge R$,
* $G(x)=H(x)$ when both $\|x\|$ and $\|H(x)\|$ are at most $r$,
* $G(x)=x$ if $H(tx)=tx$ for every $t\ge1$,
* $\|G(x)-x\|\le2M$ everywhere.

## Proof

Define
$$
D(x)=R+\max\{\|x\|-r,0\},\qquad
p(x)=\frac R{D(x)},\qquad
q(x)=\min\left\{1,\frac{R-\|x\|}{R-r}\right\}.
$$
Then $P(x)=p(x)x$ is a homeomorphism from $V$ onto the open ball of
radius $R$, with inverse $Q(y)=y/q(y)$. Indeed both maps fix the
closed ball of radius $r$. Above radius $r$, substitution gives
$q(P(x))=p(x)$ and $p(Q(y))=q(y)$.

The function $D$ is $1$-Lipschitz and $D(x)\ge\|x\|$, so
$$
|p(x)-p(y)|\,\|x\|
\le |p(x)-p(y)|D(x)
=p(y)|D(y)-D(x)|
\le p(y)\|x-y\|.
$$
Comparing $P(x)$ first to $p(y)x$ and then to $P(y)$ gives
$\|P(x)-P(y)\|\le2p(y)\|x-y\|$.

Use $G=PHQ$ on the open ball of radius $R$ and the identity
elsewhere. Inside the ball the last estimate gives
$\|G(y)-y\|\le2M q(y)$, a bound tending to zero at the boundary.
This proves continuity there, and the same argument for $H^{-1}$
gives continuity of the inverse. The two fixed-core identities give
agreement with $H$ as stated. Finally $Q(y)$ is a multiple of $y$
by a scalar at least one, proving the assertion about rays.
$\blacksquare$
