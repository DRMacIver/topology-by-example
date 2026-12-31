---
name: Hyperconnected irresolvable spaces have the homeomorphism fixed-point property
kind: implication
hypotheses: [hyperconnected, ~resolvable]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.homeomorphismFixedPointProperty_of_preirreducible_not_resolvable
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[irresolvable](../properties/resolvable.md) space has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Every homeomorphism of the space onto itself
[fixes a nonempty open set pointwise](hyperconnected-irresolvable-fixed-open.md)
and hence has a fixed point. $\blacksquare$
