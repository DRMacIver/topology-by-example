---
name: "Anticompact, Radial implies P-space"
kind: implication
hypotheses: [anticompact, radial]
conclusion: p-space
status: lean
lean: TopologyByExample.AnticompactSpace.pSpace_of_radialSpace
---
## Statement

Every [anticompact](../properties/anticompact.md) [radial](../properties/radial.md) space is a [P-space](../properties/p-space.md).

## Proof

Every [radial space](radial-implies-pseudoradial.md) is [pseudoradial](../properties/pseudoradial.md), and an
[anticompact space has no nontrivial convergent sequence](anticompact-implies-no-injective-convergent-sequence.md).
A [pseudoradial space with no nontrivial convergent sequence is a P-space](pseudoradial-no-converging-injection-implies-p-space.md).
$\blacksquare$
