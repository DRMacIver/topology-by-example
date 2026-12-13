---
name: Spaces containing $\beta\mathbb{N}$ are not scattered
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~scattered
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat
---
## Statement

No space that [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) is [scattered](../properties/scattered.md).

## Proof

Every subspace of a scattered space is scattered, whereas $\beta\mathbb{N}$ is not scattered. $\blacksquare$
