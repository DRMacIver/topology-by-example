---
name: Core-compact sequentially discrete spaces are Baire
kind: implication
hypotheses: [core-compact, sequentially-discrete]
conclusion: baire
status: lean
lean: TopologyByExample.CoreCompactBaire.baireSpace_of_sequentiallyDiscreteSpace
---
## Statement

Every [core-compact](../properties/core-compact.md) [sequentially discrete](../properties/sequentially-discrete.md) space is a [Baire space](../properties/baire.md).

## Proof

Otherwise the space contains [a sequence of pairwise different points that converges to each of its terms](core-compact-not-baire-self-converging-sequence.md). In a sequentially discrete space such a sequence is eventually constant, a contradiction. $\blacksquare$
