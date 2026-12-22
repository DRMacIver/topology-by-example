---
name: Fixed points from an invariant component with a generic point
kind: implication
hypotheses: [artinian, t0, extremally-disconnected, abelian-homeomorphism-group, ~finite-homeomorphism-group]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.fixed_extremal
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[Artinian](../properties/artinian.md) T₀ space with infinite abelian
homeomorphism group has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Take an [invariant path component](artinian-abelian-invariant-component.md).
In this Alexandrov space it is an open connected component. Any
two nonempty open subsets of it must meet, since their closures
there are clopen and hence equal to the component. By
[quasi-sobriety](artinian-implies-quasi-sober.md) this closed
irreducible set has a generic point, unique by T₀. Every
homeomorphism therefore fixes that point. $\blacksquare$
