---
name: Homogeneity of spaces with indiscrete fibres
kind: general
concerns: {properties: [homogeneous, t0]}
status: lean
lean: TopologyByExample.IndiscreteFibres.homogeneous_iff
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over a [T₀ space](../properties/t0.md) $X$.
Then $Y$ is [homogeneous](../properties/homogeneous.md) exactly
when $X$ is homogeneous and all the fibres have the same cardinality.

## Proof

Each homeomorphism of $Y$ induces a size-preserving homeomorphism of
$X$ by [permuting the fibres](indiscrete-fibres-fixed-points.md).
Transitivity upstairs thus gives transitivity downstairs and forces
all sizes to agree.

Conversely, suppose the sizes agree and $X$ is homogeneous. Given two
points of $Y$, take a homeomorphism sending the first point's image in
$X$ to the second point's image. Lift this homeomorphism by choosing
bijections of the fibres, sending the first point to the second. $\blacksquare$
