---
name: Every finite space is a Baire space
kind: implication
hypotheses: [finite]
conclusion: baire
status: lean
lean: TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite
---
## Statement

Every [finite](../properties/finite.md) space is a [Baire space](../properties/baire.md).

## Proof

A countable family of dense open subsets of a finite space has only finitely many distinct members, and a finite intersection of dense open sets is dense. $\blacksquare$
