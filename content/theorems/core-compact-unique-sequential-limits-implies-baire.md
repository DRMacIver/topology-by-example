---
name: Core-compact spaces with unique sequential limits are Baire
kind: implication
hypotheses: [core-compact, unique-sequential-limits]
conclusion: baire
status: lean
lean: TopologyByExample.CoreCompactBaire.baireSpace_of_uniqueSequentialLimitsSpace
---
## Statement

Every [core-compact](../properties/core-compact.md) space with [unique sequential limits](../properties/unique-sequential-limits.md) is a [Baire space](../properties/baire.md).

## Proof

Otherwise the space contains [a sequence of pairwise different points that converges to each of its terms](core-compact-not-baire-self-converging-sequence.md). This sequence has more than one limit, a contradiction. $\blacksquare$

In particular every [locally compact](../properties/locally-compact.md) space with unique sequential limits is a Baire space, since [locally compact spaces are core-compact](locally-compact-implies-core-compact.md).
