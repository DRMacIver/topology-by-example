---
name: 'Compactness from a countable clopen algebra and disjoint refinements'
kind: implication
hypotheses: [countably-many-clopen-sets, ultraparacompact]
conclusion: compact
status: lean
lean: TopologyByExample.CountablyManyClopenSets.compact_of_ultra
---
## Statement

An [ultraparacompact](../properties/ultraparacompact.md) space with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [compact](../properties/compact.md).

## Proof

Take a disjoint open refinement of an arbitrary open cover. Label each
piece by a cover member containing it. Assigning each point the label
of its piece gives a locally constant map. Its
[range is finite](countable-clopens-locally-constant-finite.md),
so the labels used form a finite subcover. $\blacksquare$
