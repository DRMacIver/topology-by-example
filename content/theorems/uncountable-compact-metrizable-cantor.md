---
name: Cantor copies in compact metrizable spaces
kind: implication
hypotheses: [compact, metrizable, ~countable]
conclusion: contains-cantor-set
status: lean
lean: TopologyByExample.ContainsCantorSet.of_compact_metrizable
---
## Statement

Every [uncountable](../properties/countable.md) [compact](../properties/compact.md) [metrizable](../properties/metrizable.md) space [contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

A compact metric space is complete and separable. Apply the
[perfect set theorem](uncountable-polish-contains-cantor-set.md). $\blacksquare$
