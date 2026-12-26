---
name: Pseudocompactness and countable compactness
order: 5
status: lean
lean: TopologyByExample.TwoSidedGap.Data.pseudocompactSpace_iff
---
## Statement

A two-sided gap space is [pseudocompact](../../../properties/pseudocompact.md)
if and only if it is [countably compact](../../../properties/countably-compact.md).

## Proof

*If $X$ is countably compact.* This gives
[pseudocompactness](../../../theorems/countably-compact-implies-pseudocompact.md).

*If $X$ is pseudocompact.* Failure of [capture](capture.md) would give an
infinite set of isolated natural points with no accumulation point. It would
be closed, [contradicting pseudocompactness](../../../theorems/closed-discrete-isolated-not-pseudocompact.md).
Hence capture holds, which gives countable compactness. $\blacksquare$
