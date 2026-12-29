---
name: The Euler criterion for isotopies of closed triangulated manifolds
kind: general
concerns: {properties: [locally-n-euclidean, connected, cw-complex, euler-characteristic-zero, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.PL.FinitelyTriangulable.isotopy_iff_eulerCharacteristicZero
---
## Statement

On a nonempty [connected](../properties/connected.md) space $X$
with a [finite triangulation](../glossary/simplicial-complex.md)
and [Euclidean charts](../properties/locally-n-euclidean.md) of
a fixed dimension $d$, the identity is isotopic to a fixed-point-free
homeomorphism if and only if $X$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

The closed simplices are compact balls giving a finite cover of $X$.
Their relative
interiors are the cells of a [CW structure](../properties/cw-complex.md),
since the boundary of each simplex is a union of lower-dimensional
simplices and the realisation has the weak topology. In barycentric
coordinates $X$ is homeomorphic to a subspace of a Euclidean space,
so it is Hausdorff and second-countable. With the given charts this
makes $X$ a [topological manifold](../properties/topological-manifold.md).

*A fixed-point-free endpoint forces vanishing.* An isotopy from the
identity to a fixed-point-free homeomorphism gives a
[homotopy](../glossary/homotopy-and-retract.md) to a fixed-point-free
continuous map. Since $X$ is nonempty, compact and connected, the
[Euler obstruction for continuous maps](cw-manifold-euler-motion.md)
applies.

*Vanishing gives a fixed-point-free endpoint.* If $d\ne3$, use the
[Euler criterion in dimensions other than three](cw-manifold-euler-isotopy-except-three.md).
For $d=3$, the [isotopy for triangulated three-manifolds](triangulated-three-manifold-motion.md)
already moves every point at each positive time. $\blacksquare$
