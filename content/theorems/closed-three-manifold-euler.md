---
name: The Euler characteristic of a closed topological three-manifold
kind: general
concerns: {properties: [compact, t2, locally-n-euclidean, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.PL.eulerCharacteristicZero_of_three
---
## Statement

Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space
[locally homeomorphic to $\mathbb R^3$](../properties/locally-n-euclidean.md)
has [Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

The space has a [finite triangulation](closed-three-manifold-triangulation.md).
Apply the [Euler characteristic formula for triangulated manifolds
of odd dimension](triangulated-odd-manifold-euler.md) with $d=3$.
$\blacksquare$
