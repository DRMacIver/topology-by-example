---
name: Nonclosed points form a countable clopen subspace under open orbits and countable dispersion
kind: general
concerns:
  properties: [open-orbits, has-countable-dispersion-set, has-closed-point, countable]
status: lean
lean: TopologyByExample.OrbitDispersion.nonclosed
---
## Statement

Suppose $X$ has [open homeomorphism orbits](../properties/open-orbits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
The set $B$ of points $y$ such that $\{y\}$ is not closed is countable and clopen.

## Proof

Homeomorphisms preserve closed points, so $B$ and its complement are
unions of open orbits. Thus $B$ is clopen.

Let $D$ be a countable dispersion set. For each $z\in D$ whose orbit
meets $X\setminus D$ choose a homeomorphism $f_z$ with $f_z(z)\notin D$.
For the remaining $z\in D$ let $f_z$ be the identity.

For $y\in B\setminus D$ choose $z\ne y$ in $\overline{\{y\}}$.
Since $X\setminus D$ is [T₁](totally-disconnected-implies-t1.md),
we have $z\in D$. The open orbit of $z$ contains $y$, so
$f_z(z)\notin D$. But $f_z(z)$ lies in the closure of $\{f_z(y)\}$
and differs from $f_z(y)$. Again using the T₁ property of $X\setminus D$,
we get $f_z(y)\in D$. Hence
$$
B\subseteq D\cup\bigcup_{z\in D}f_z^{-1}(D).
$$
The right hand side is countable. $\blacksquare$
