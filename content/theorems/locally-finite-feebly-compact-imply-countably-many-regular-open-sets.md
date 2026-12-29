---
name: Finite cellularity from finite neighbourhoods and feeble compactness
kind: implication
hypotheses: [locally-finite, feebly-compact]
conclusion: countably-many-regular-open-sets
status: lean
lean: TopologyByExample.FeeblyCompactSpace.regularOpens_of_locallyFinite
---
## Statement

A [locally finite](../properties/locally-finite.md)
[feebly compact](../properties/feebly-compact.md) space has at most
[countably many regular open sets](../properties/countably-many-regular-open-sets.md),
in fact only finitely many.

## Proof

Each point has a finite neighbourhood, which can meet only finitely
many members of any pairwise disjoint family. An infinite disjoint
family of nonempty open sets would therefore contradict
[feeble compactness](feebly-compact-locally-finite.md).
The [finite cellularity criterion](finite-regular-open-algebra.md)
gives the conclusion. $\blacksquare$
