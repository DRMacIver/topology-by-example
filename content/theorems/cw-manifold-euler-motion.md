---
name: Deforming the identity on a closed manifold with a CW structure
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, euler-characteristic-zero, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.motion_iff_eulerCharacteristicZero
---
## Statement

On a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) [topological manifold](../properties/topological-manifold.md)
$X$ with a [CW structure](../properties/cw-complex.md), the identity
is [homotopic](../glossary/homotopy-and-retract.md) to a continuous
map without fixed points if and only if
[the Euler characteristic of $X$ vanishes](../properties/euler-characteristic-zero.md).

## Proof

*Vanishing Euler characteristic gives a deformation.* A compact CW-complex
is [metrizable](cw-complex-compact-implies-metrizable.md). Choose a
compatible metric and apply the
[small maps theorem](cw-manifold-small-maps.md) with $\varepsilon=1$.

*A deformation forces the Euler characteristic to vanish.* By
[local additivity](lefschetz-local-additivity.md), a fixed-point-free
map has Lefschetz number zero. Homotopic maps act identically on
homology, so the Lefschetz number of the identity is zero.
The trace of the identity in each degree is the corresponding
[Betti number](../glossary/singular-homology.md). The alternating sum
of these numbers is $\chi(X)$. $\blacksquare$
