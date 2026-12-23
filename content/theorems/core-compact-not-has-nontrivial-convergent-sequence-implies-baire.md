---
name: Core-compact spaces without nontrivial convergent sequences are Baire
kind: implication
hypotheses: [core-compact, ~has-nontrivial-convergent-sequence]
conclusion: baire
status: lean
lean: TopologyByExample.CoreCompactBaire.baireSpace_of_not_hasNontrivialConvergentSequence
---
## Statement

Every [core-compact](../properties/core-compact.md) space without a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is a [Baire space](../properties/baire.md).

## Proof

A core-compact space that is not a Baire space contains [a sequence of pairwise different points that converges to each of its terms](core-compact-not-baire-self-converging-sequence.md). $\blacksquare$
