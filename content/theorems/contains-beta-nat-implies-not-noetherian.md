---
name: Spaces containing $\beta\mathbb{N}$ are not Noetherian
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~noetherian
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.not_noetherianSpace_of_containsBetaNat
---
## Statement

No space that [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) is [Noetherian](../properties/noetherian.md).

## Proof

The embedded image of $\mathbb{N} \subseteq \beta\mathbb{N}$ is an infinite discrete subspace, which cannot be compact, whereas every subspace of a Noetherian space is compact. $\blacksquare$
