---
name: 'The hitting test for pseudocompactness'
order: 3
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.pseudocompact_iff
---
## Statement

The space $Y$ is pseudocompact if and only if the traces are hitting.

## Proof

*Sufficiency.* Each member of the
[ordinal base](../../ordinal-patches/results/base.md) is compact,
so hitting gives boundedness of continuous real functions
by the [compact lift argument](../../../theorems/integer-trace-pseudocompactness.md).

*Necessity.* An infinite set of integers missed by the traces
would be [closed and discrete](../../../theorems/integer-trace-pseudocompactness.md)
and consist of isolated points, supporting an unbounded
continuous real function. $\blacksquare$
