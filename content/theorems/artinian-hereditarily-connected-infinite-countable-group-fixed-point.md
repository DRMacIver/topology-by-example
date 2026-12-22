---
name: Fixed points in infinite hereditarily connected Artinian spaces
kind: implication
hypotheses: [artinian, hereditarily-connected, countable-homeomorphism-group, ~finite]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixed_of_infinite
---
## Statement

An [infinite](../properties/finite.md)
[hereditarily connected](../properties/hereditarily-connected.md)
[Artinian space](../properties/artinian.md) with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Only [finitely many points have indistinguishable partners](countable-homeomorphism-group-finite-inseparable-points.md).
Choose a point outside this finite set. Every homeomorphism sends it to
[an indistinguishable point](artinian-hereditarily-connected-orbits.md),
so fixes it. $\blacksquare$
