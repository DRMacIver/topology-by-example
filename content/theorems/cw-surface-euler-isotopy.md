---
name: The Euler characteristic and isotopies on a topological surface
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, euler-characteristic-zero, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.positive_isotopy_iff_eulerCharacteristicZero_of_two
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) topological surface without
boundary admitting a [CW structure](../properties/cw-complex.md).

There is an isotopy $H_t$ of $X$ starting at the identity and
having no fixed points at any $0<t\le1$ if and only if the
[Euler characteristic of $X$ is zero](../properties/euler-characteristic-zero.md).
In particular, if $\chi(X)=0$ then $X$ fails the
[homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Such an isotopy gives a homotopy from the identity to a map
without fixed points, so the
[obstruction for continuous maps](cw-manifold-euler-motion.md)
implies $\chi(X)=0$. Conversely, $X$ has a compatible metric
since it is a compact CW-complex. If $\chi(X)=0$, the
[small isotopies of a surface](cw-surface-small-isotopies.md)
give the required motion. Its time-one map is a fixed-point-free
homeomorphism. $\blacksquare$
