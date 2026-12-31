---
name: Small fixed-point-free isotopies of topological surfaces
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, euler-characteristic-zero, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.small_isotopy_of_surface
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) topological surface without
boundary, with a [CW structure](../properties/cw-complex.md) and
a compatible metric $d$. Suppose its
[Euler characteristic is zero](../properties/euler-characteristic-zero.md).

For every $\varepsilon>0$ there is an isotopy of homeomorphisms
$H_t$ of $X$ starting at the identity with
$$
0<d(H_t(x),x)<\varepsilon\qquad (x\in X,\ 0<t\le1).
$$
Both $H_t(x)$ and $H_t^{-1}(x)$ are continuous in $(t,x)$.

## Proof

The surface has a [real $C^2$ structure](compact-surface-smoothing.md)
with the same topology. The
[small isotopy theorem](cw-manifold-small-isotopies.md)
therefore applies with the given metric. $\blacksquare$
