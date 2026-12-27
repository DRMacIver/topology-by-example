---
name: Compacta of submetrizable spaces without Cantor copies
kind: implication
hypotheses: [submetrizable, ~contains-cantor-set]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.CompactSetsCountable.of_no_cantor
---
## Statement

A [submetrizable](../properties/submetrizable.md) space containing
no [Cantor set](../properties/contains-cantor-set.md) has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Use the [continuous injection](metric-injection-no-cantor-compact-sets-countable.md)
given by the identity into a coarser metrizable topology. $\blacksquare$
