---
name: Symmetries from a single infinite indiscrete fibre
kind: general
concerns: {properties: [t0, abelian-homeomorphism-group, torsion-homeomorphism-group]}
status: lean
lean: TopologyByExample.IndiscreteFibres.infinite_actions
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over a [T₀ space](../properties/t0.md).
If one fibre is infinite then the homeomorphism group of $Y$ is neither
[abelian](../properties/abelian-homeomorphism-group.md) nor
[torsion](../properties/torsion-homeomorphism-group.md).

## Proof

Every permutation of the fibre extends by the identity elsewhere
to a homeomorphism. Two transpositions sharing exactly one point
do not commute. On a countably infinite subset indexed by $\mathbb Z$,
the shift by one, fixing all remaining points, has infinite order. $\blacksquare$
