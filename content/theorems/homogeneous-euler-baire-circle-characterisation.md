---
name: "Recognising the circle by vanishing Euler characteristic"
kind: characterisation
hypotheses: [t2, normal, second-countable, baire, nondegenerate, connected, locally-path-connected, homogeneous, dim-at-most-one, euler-characteristic-zero]
spaces: [circle]
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_homogeneous_euler_baire
---
## Statement

Every nondegenerate connected locally path connected homogeneous second
countable normal Hausdorff Baire space of covering dimension at most one
with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

The [local real coordinates](homogeneous-euler-one-manifold.md)
and [classification of connected $1$-manifolds](connected-one-manifold-characterisation.md)
give the line or the circle. The line is contractible, hence rationally
acyclic. Its [Euler characteristic cannot vanish](rationally-acyclic-implies-not-euler-characteristic-zero.md),
so only the circle remains. $\blacksquare$
