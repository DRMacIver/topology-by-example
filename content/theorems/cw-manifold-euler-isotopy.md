---
name: The Euler characteristic and fixed-point-free isotopies
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, euler-characteristic-zero, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_iff_eulerCharacteristicZero
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) real $C^1$ manifold without
boundary admitting a [CW structure](../properties/cw-complex.md).
There is an isotopy $H_t$ of $X$ starting at the identity and having
no fixed point at any $0<t\le 1$ if and only if the
[Euler characteristic of $X$ is zero](../properties/euler-characteristic-zero.md).

## Proof

An isotopy of this kind is in particular a homotopy from the identity
to a fixed-point-free map. The
[obstruction for continuous maps](cw-manifold-euler-motion.md)
therefore forces $\chi(X)=0$.

Conversely, give $X$ a compatible metric, possible since it is a
compact CW-complex. If $\chi(X)=0$, the
[small isotopy theorem](cw-manifold-small-isotopies.md) supplies the
desired isotopy. $\blacksquare$

Without choosing a differentiable atlas, the
[criterion for topological manifolds](cw-topological-manifold-euler-isotopy.md)
characterises when an isotopy can have a fixed-point-free endpoint.
In [dimension three](closed-three-manifold-motion.md) the entire
isotopy can still avoid fixed points at every positive time.
