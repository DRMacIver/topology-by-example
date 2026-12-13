---
name: Spaces containing $\beta\mathbb{N}$ are not anticompact
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~anticompact
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat
---
## Statement

No space that [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) is [anticompact](../properties/anticompact.md).

## Proof

The embedded image of $\beta\mathbb{N}$ is an infinite compact subset. $\blacksquare$
