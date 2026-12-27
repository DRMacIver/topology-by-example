---
name: 'Countable compactness and the ordinal topology'
order: 4
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.countably_compact_iff
---
## Statement

The space $Y$ is countably compact if and only if the ordinal part
has its ordinary topology and the traces are hitting.

## Proof

*Sufficiency.* The ordinary ordinal part is
[countably compact](../../ordinal-patches/results/pseudocompactness.md)
and its [basic sets are compact](../../ordinal-patches/results/base.md).
Apply the [integer trace criterion](../../../theorems/integer-trace-countable-compactness.md).

*Necessity.* Countable compactness passes to the
[closed ordinal part](../../moore-trace-extensions/results/embedding.md),
forcing its [ordinary topology](../../ordinal-patches/results/pseudocompactness.md).
It also [implies pseudocompactness](../../../theorems/countably-compact-implies-pseudocompact.md),
so the traces are [hitting](pseudocompactness.md). $\blacksquare$
