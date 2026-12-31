---
name: 'Strong star-Lindelöfness from countable extent and the fixed-point property'
kind: implication
hypotheses: [fixed-point-property, countable-extent]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.OnePointTests.strong_star_fixed
---
## Statement

Every space with the [fixed-point property](../properties/fixed-point-property.md)
and [countable extent](../properties/countable-extent.md) is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

By the [fixed-point property](fixed-point-property-closed-specialization.md)
each singleton closure contains a closed point. Thus the
[closed point test for countable stars](countable-extent-closed-points-strong-star.md)
applies with the empty exceptional set. $\blacksquare$
