---
name: Fixed points in completely normal Artinian spaces without isolated points
kind: implication
hypotheses: [artinian, completely-normal, abelian-homeomorphism-group,
  countable-homeomorphism-group, ~finite, ~has-isolated-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixed_of_completelyNormal
---
## Statement

Let $X$ be an infinite [completely normal](../properties/completely-normal.md)
[Artinian](../properties/artinian.md) space without isolated points.
If its homeomorphism group is countable and abelian, $X$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Every orbit consists of
[topologically indistinguishable points](artinian-completely-normal-abelian-orbits.md).
By countability of the group, only
[finitely many points](countable-homeomorphism-group-finite-inseparable-points.md)
have a distinct indistinguishable partner. Every point outside
that finite set is fixed by all homeomorphisms. $\blacksquare$
