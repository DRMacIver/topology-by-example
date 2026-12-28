---
name: 'The patch test for countable extent'
order: 5
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.extent_iff
---
## Statement

The extension has countable extent if and only if each
uncountable set of ordinals meets some patch infinitely often.

## Proof

*Sufficiency.* The [patch condition](../../ordinal-patches/results/extent.md)
gives countable extent on the ordinal part, which
[passes to the extension](../../../theorems/integer-trace-extent.md).

*Necessity.* Countable extent [passes back](../../../theorems/integer-trace-extent.md)
to the ordinal part. The same [patch test](../../ordinal-patches/results/extent.md)
gives the required infinite intersection. $\blacksquare$
