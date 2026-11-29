---
name: Limit point compact spaces have countable extent
kind: implication
hypotheses: [limit-point-compact]
conclusion: countable-extent
status: lean
lean: TopologyByExample.countableExtent_of_limitPointCompact
cross_ids:
  pi-base: [T000569]
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

Every uncountable subset is infinite, so it has an accumulation point.
$\blacksquare$
