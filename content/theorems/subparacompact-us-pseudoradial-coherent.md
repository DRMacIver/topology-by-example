---
name: Coherence of subparacompact pseudoradial spaces with unique sequential limits
kind: implication
hypotheses: [subparacompact, unique-sequential-limits, pseudoradial]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactGDelta.coherent_of_pseudoradial
---
## Statement

Every [subparacompact](../properties/subparacompact.md)
[pseudoradial](../properties/pseudoradial.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Every compact set is countably compact and therefore
[sequentially compact](pseudoradial-us-countably-compact-subsets.md).
The [compact intersection criterion](subparacompact-us-compact-sequences-coherent.md)
gives coherence. $\blacksquare$
