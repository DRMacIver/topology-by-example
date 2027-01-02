---
name: "\u03a3-compact, Submetrizable implies Countable tightness"
kind: implication
hypotheses: [sigma-compact, submetrizable]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.countablyTightSpace_of_sigmaCompactSpace_of_submetrizableSpace
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [submetrizable](../properties/submetrizable.md) space has [countable tightness](../properties/countable-tightness.md).

## Proof

A [σ-compact submetrizable space is hereditarily separable](sigma-compact-submetrizable-implies-hereditarily-separable.md), and every
[hereditarily separable space has countable tightness](hereditarily-separable-implies-countable-tightness.md).
$\blacksquare$
