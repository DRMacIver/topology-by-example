---
name: Arc-like continua as inverse limits of arcs
kind: general
status: lean
lean: TopologyByExample.ArcLike.hasIntervalMaps_iff_onto_inverse_limit
references:
  - {source: nadler-continuum-theory, locator: "12.17–12.19, pp. 241–247"}
---
## Statement

Let $X$ be a compact metric space. The following are equivalent.

1. For every $\varepsilon>0$, there is a continuous surjection $g:X\to I$
   whose fibres have pairwise distances less than $\varepsilon$.
2. There are continuous surjections $f_n:I\to I$ such that $X$ is
   homeomorphic to the inverse limit of $(I,f_n)$.

The first condition is equivalent to the
[strict fibre-diameter condition](arc-like-fiber-diameter.md) for a
nondegenerate arc-like continuum.

## Proof

*An inverse-limit representation gives fine interval maps.* Identify
$X$ with the inverse limit and fix $\varepsilon>0$. If every projection
$\pi_n$ has a fibre containing points at distance at least $\varepsilon$,
the sets
$$F_n=\{(x,y)\in X^2:d_X(x,y)\ge\varepsilon,\ \pi_n(x)=\pi_n(y)\}$$
are nonempty compact sets. They decrease because the coordinates satisfy
the bonding equations. Compactness gives a pair in every $F_n$.
Its points have identical coordinates and hence are equal, contradicting
their distance bound. Some $\pi_n$ therefore has the required small fibres.
It is [onto](sequential-inverse-limit-projections.md), since the bonds are onto.

*Fine interval maps give a representation.* Choose an onto map $g_0$
with fibres smaller than $1$. The
[uniform small-fibre bound](compact-small-fibers-uniform-control.md)
gives $0<r_0\le1/8$ such that $d_X(x,y)\ge1$ implies
$|g_0(x)-g_0(y)|>2r_0$.
Suppose maps through stage $n$ and positive radii $r_0,\ldots,r_n$
have been chosen. Uniform continuity of the finitely many earlier
compositions specifies how closely a new factorization must approximate
$g_n$. The [approximate factorization theorem](approximate-interval-factorization.md)
then gives a sufficiently fine onto map $g_{n+1}$ and a continuous bond
$f_n:I\to I$. Choose them so that the fibres of $g_{n+1}$ have pairwise
distances less than $1/(n+2)$ and every earlier composition changes by
at most $r_i/(2\cdot2^n)$. Choose $0<r_{n+1}\le1/8$ so that pairs at
distance at least $1/(n+2)$ have $g_{n+1}$-images separated by more than
$2r_{n+1}$.

The [controlled approximate-sequence theorem](approximate-inverse-limit-homeomorphism.md)
gives an actual homeomorphism $X\cong L$ for the resulting bonds.
Distinct points satisfy one of the separation thresholds $1/(i+1)$,
as that theorem requires. Write $\varphi_i:X\to I$ for its coordinates.
Their distance from $g_i$ is at most $r_i\le1/8$, so their images
contain distinct points within $1/8$ of $0$ and $1$.

The space $L$ is [nonempty and connected](sequential-inverse-limit-connected.md).
Thus each coordinate image $J_i=\varphi_i(X)$ is a nondegenerate closed
interval. Restricting $f_i$ to $J_{i+1}$ gives an onto map to $J_i$:
every coordinate value comes from a compatible point of $L$.
The restricted inverse limit is homeomorphic to $L$ by coordinate
inclusion, since precisely the same compatible sequences occur.
Conjugating each restriction by a homeomorphism $J_i\cong I$ gives the
required onto interval system. $\blacksquare$
