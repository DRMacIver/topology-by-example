---
name: Compact subsets and a Lindelöf deleted square
kind: implication
hypotheses: [t2, lindelof-deleted-square, ~contains-cantor-set]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.CompactSetsCountable.of_deleted_square
---
## Statement

A [Hausdorff](../properties/t2.md) space with a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) and no [Cantor set](../properties/contains-cantor-set.md) has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each compact subset is [metrizable](lindelof-deleted-square-compacta.md).
If it were uncountable, it would
[contain a Cantor set](uncountable-compact-metrizable-cantor.md). $\blacksquare$
