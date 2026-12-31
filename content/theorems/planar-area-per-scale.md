---
name: 'A separate neighbourhood area contribution from every controlled scale'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.area_per_scale
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement, and suppose
$f:K\to K$ is continuous without fixed points. Write
$U_\delta=\{z:\operatorname{dist}(z,K)<\delta\}$ and use $|S|$
for planar area. A sequence $r_0,r_1,\ldots$ of positive numbers
is *controlled* if for every $i$,
$$
 2r_i\le r_{i+1},\qquad
 |x-y|<4r_i\ \Longrightarrow\ |f(x)-f(y)|\le r_{i+1}
 \quad(x,y\in K).
$$

There exist $c,R>0$ such that for every controlled sequence
$(r_i)$, every $0<\delta\le r_0$ and every $n\ge0$ with $r_i\le R$
for $0\le i<n$,
$$
 |U_\delta\setminus K|\ge c\delta n.
$$

## Proof

Take $a,R_0$ from the [displacement estimate](planar-displacement-scale.md),
put $R=R_0/2$ and $\eta=\delta/3$. The case $n=0$ follows from
nonnegativity. For each $j<n$ take a
[radial test](planar-radial-test.md) $p_j,g_j$ at $r=r_j$,
$t=2r_j$ with this same $\eta$. Here $2r_j\le R_0$. The pair
has distance below $4r_j$, so control of the sequence allows
$b=r_{j+1}$. Form the
[disjoint regions](planar-disjoint-layers.md) $A_j$.
Here $2\eta\le r_0$ and $\eta\le r_j\le R\le\min(1,a)$.

*The remaining radii.* At index $j$ the discarded intervals
have total length at most
$$
 4\sum_{i<j}r_{i+1}\le8r_j\le a/2
$$
by geometric growth and $16R_0\le a$. Thus radii of total
length at least $a/2$ remain in $[2a,3a]$.

*Packing discs.* Choose a maximal subset $F$ of the remaining
radii with pairwise distances at least $2\eta$. Such a set can
be obtained greedily since the interval is bounded and each
additional radius must be separated from all its predecessors.
The intervals of radius $2\eta$ centred at $F$ cover all remaining
radii, so $4\eta\,\#F\ge a/2$.

Each $\rho\in F$ gives an [open disc](planar-discs-in-layers.md)
of radius $\eta$ contained in $A_j\cap(U_\delta\setminus K)$
with centre at distance $\rho$ from $p_j$. The discs are pairwise
disjoint by the reverse triangle inequality. Their total area is
at least
$$
 \pi\eta^2\,\frac{a}{8\eta}=\frac{\pi a\delta}{24}.
$$
The regions at different indices are disjoint, so adding over $j<n$
gives the bound with $c=\pi a/24$. $\blacksquare$
