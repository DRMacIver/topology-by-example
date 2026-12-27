---
name: 'The label test for a $G_\delta$-diagonal'
order: 6
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.diagonal_iff
---
## Statement

The extension has a $G_\delta$-diagonal if and only if the ordinal
part admits a table of labels with independent neighbourhoods.

## Proof

*Sufficiency.* An [independent table](../../ordinal-patches/results/diagonal.md)
gives a $G_\delta$-diagonal on the ordinal part, which
[lifts to the extension](../../../theorems/integer-trace-diagonal.md).

*Necessity.* Restrict the $G_\delta$-diagonal to the square of
the ordinal part. The [converse label test](../../ordinal-patches/results/diagonal.md)
now supplies a table. $\blacksquare$
