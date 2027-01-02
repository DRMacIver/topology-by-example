---
name: "\u03a3-compact, Submetrizable implies Separable"
kind: implication
hypotheses: [sigma-compact, submetrizable]
conclusion: separable
status: lean
lean: TopologyByExample.separableSpace_of_sigmaCompactSpace_of_submetrizableSpace
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [submetrizable](../properties/submetrizable.md) space is [separable](../properties/separable.md).

## Proof

A [σ-compact submetrizable space is hereditarily separable](sigma-compact-submetrizable-implies-hereditarily-separable.md), and every
[hereditarily separable space is separable](hereditarily-separable-implies-separable.md).
$\blacksquare$
