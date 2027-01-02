---
name: "\u03a3-compact, Submetrizable implies Hereditarily Lindel\u00f6f"
kind: implication
hypotheses: [sigma-compact, submetrizable]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.hereditarilyLindelofSpace_of_sigmaCompactSpace_of_submetrizableSpace
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [submetrizable](../properties/submetrizable.md) space is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

A [σ-compact submetrizable space has a countable network](sigma-compact-submetrizable-implies-countable-network.md), and every
[space with a countable network is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
$\blacksquare$
