---
name: "\u03a3-compact, Submetrizable implies Hereditarily separable"
kind: implication
hypotheses: [sigma-compact, submetrizable]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [submetrizable](../properties/submetrizable.md) space is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

A [σ-compact submetrizable space has a countable network](sigma-compact-submetrizable-implies-countable-network.md), and every
[space with a countable network is hereditarily separable](countable-network-implies-hereditarily-separable.md).
$\blacksquare$
