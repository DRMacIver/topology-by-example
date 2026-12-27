---
name: Cantor copies forced by productive Lindelöfness
kind: implication
hypotheses: [metrizable, productively-lindelof, ~countable]
conclusion: contains-cantor-set
status: lean
lean: TopologyByExample.ProductivelyLindelof.containsCantorSet
---
## Statement

Every [uncountable](../properties/countable.md) [productively Lindelöf](../properties/productively-lindelof.md) [metrizable](../properties/metrizable.md) space [contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

Such a space has
[an uncountable compact subset](productively-lindelof-metrizable-countable-compacta.md).
That subset [contains a Cantor set](uncountable-compact-metrizable-cantor.md). $\blacksquare$
