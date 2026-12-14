---
name: Spaces containing $\beta\mathbb{N}$ are not hereditarily Lindelöf
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~hereditarily-lindelof
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.not_hereditarilyLindelofSpace_of_containsBetaNat
---
## Statement

No space that [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

$\beta\mathbb{N}$ contains an uncountable discrete subspace (of cardinality $\mathfrak{c}$), which is not Lindelöf. $\blacksquare$
