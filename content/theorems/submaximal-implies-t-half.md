---
name: Submaximal spaces are $T_{1/2}$
kind: implication
hypotheses: [submaximal]
conclusion: t-half
status: lean
lean: TopologyByExample.SubmaximalSpace.tHalf
---
## Statement

Every [submaximal](../properties/submaximal.md) space is
[$T_{1/2}$](../properties/t-half.md).

## Proof

A singleton which is not open has empty interior, so is closed by
[submaximality](../properties/submaximal.md). $\blacksquare$
