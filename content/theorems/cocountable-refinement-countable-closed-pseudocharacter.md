---
name: Countable closed pseudocharacter after countable deletions
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.CocountableRefinement.closedPseudocharacter
lean_proof: TopologyByExample.CocountableRefinement.closedPseudocharacter h1
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a space with [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
has countable closed pseudocharacter.

## Proof

The open neighbourhoods witnessing the property remain open, and their
closures can only shrink. They still contain the point, so their
intersection remains the same singleton. $\blacksquare$
