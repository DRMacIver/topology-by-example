---
name: When the identity on a closed CW manifold is isotopic to a fixed-point-free homeomorphism
kind: general
concerns: {properties: [cw-complex, compact, connected, topological-manifold, homeomorphism-fixed-point-property, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_iff_eulerCharacteristicZero_of_manifold
---
## Statement

On a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md)
[topological manifold](../properties/topological-manifold.md) $X$
with a [CW structure](../properties/cw-complex.md), the identity is
isotopic to a fixed-point-free homeomorphism if and only if $X$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

*An isotopy forces the Euler characteristic to vanish.* An isotopy
gives a homotopy from the identity to a continuous map without fixed
points. Apply the [Euler criterion for such homotopies](cw-manifold-euler-motion.md).

*Vanishing Euler characteristic gives an isotopy.* Let $d$ be the
common chart dimension of $X$. For $d\ne3$, apply the
[isotopy theorem in these dimensions](cw-manifold-euler-isotopy-except-three.md).
For $d=3$, take the
[isotopy moving every point at every positive time](closed-three-manifold-motion.md)
with $W=X\times X$ and use its endpoint. $\blacksquare$
