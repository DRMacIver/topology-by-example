---
name: Fixed points in nonempty completely normal ultraconnected Artinian $T_0$ spaces
kind: implication
hypotheses: [artinian, completely-normal, ultraconnected, t0, ~empty-space-property]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixed_of_t0
---
## Statement

A [nonempty](../properties/empty-space-property.md)
[completely normal](../properties/completely-normal.md)
[ultraconnected](../properties/ultraconnected.md)
[Artinian](../properties/artinian.md) [$T_0$ space](../properties/t0.md)
has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Starting with any point of the space, the
[invariant class theorem](artinian-completely-normal-ultraconnected-invariant-classes.md)
gives a point $y$ that every homeomorphism sends to a point
indistinguishable from $y$. The $T_0$ axiom forces every homeomorphism
to fix $y$. $\blacksquare$
